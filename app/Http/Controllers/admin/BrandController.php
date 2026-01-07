<?php

namespace App\Http\Controllers\admin;

use App\Http\Controllers\Controller;
use Illuminate\Http\Request;
use App\models\Brand;
use Illuminate\Support\Facades\Validator;

class BrandController extends Controller
{
     // This method will return all brands
    public function index(){
        $brands = Brand::orderBy('created_at','Desc')->get();
        return response()->json([
            'status' => 200,
            'data' => $brands
        ]);
    }

    // This method will store all brands in db
    public function store(Request $request){
        $validator = Validator::make($request->all(), [
            'name' => 'required'
        ]);

        if($validator->fails()){
            return response()->json([
                'status' => 400,
                'errors' => $validator->errors()
            ],400);
        }

        $brands = new Brand();
        $brands->name = $request->name;
        $brands->status = $request->status;
        $brands->save();

        return response()->json([
            'status' => 200,
            'message' => 'Brand added successfully.',
            'data' => $brands
        ],200);
    }

    // This method will return a single brand
    public function show($id){
        $brands = Brand::find($id);

        if($brands == null){
            return response()->json([
                'status' => 404,
                'message' => 'Brand not found.',
                'data' => []
            ],404);
        }

        return response()->json([
            'status' => 200,
            'data' => $brands
        ]);
    }

    // This method will update a single brand
    public function update($id, Request $request){
        $brands = Brand::find($id);

        if($brands == null){
            return response()->json([
                'status' => 404,
                'message' => 'Brand not found.',
                'data' => []
            ],404);
        }

        $validator = Validator::make($request->all(), [
            'name' => 'required'
        ]);

        if($validator->fails()){
            return response()->json([
                'status' => 400,
                'errors' => $validator->errors()
            ],400);
        }

        $brands->name = $request->name;
        $brands->status = $request->status;
        $brands->save();

        return response()->json([
            'status' => 200,
            'message' => 'Brand updated successfully.',
            'data' => $brands
        ],200);
    }


    // This method will destroy a single brand
    public function destroy($id){
        $brands = Brand::find($id);

        if($brands == null){
            return response()->json([
                'status' => 404,
                'message' => 'Brand not found.',
                'data' => []
            ],404);
        }

        $brands->delete();
        return response()->json([
            'status' => 200,
            'message' => 'Brand deleted successfully.'
        ],200);
    }
}
