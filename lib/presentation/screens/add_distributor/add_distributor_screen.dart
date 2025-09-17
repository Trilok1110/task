import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';

import '../../../core/utils/validators.dart';
import '../../../logic/bloc/add_distributor/add_distributor_bloc.dart';
import '../../../logic/bloc/add_distributor/add_distributor_event.dart';
import '../../../logic/bloc/add_distributor/add_distributor_state.dart';
import '../common/loading_button.dart';

class AddDistributorScreen extends StatefulWidget {
  final dynamic item;

  const AddDistributorScreen({super.key, this.item});

  @override
  State<AddDistributorScreen> createState() => _AddDistributorScreenState();
}

class _AddDistributorScreenState extends State<AddDistributorScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _businessTypeController = TextEditingController();
  final _gstNoController = TextEditingController();
  final _addressController = TextEditingController();
  final _pincodeController = TextEditingController();
  final _nameController = TextEditingController();
  final _mobileController = TextEditingController();
  final _stateController = TextEditingController();
  final _cityController = TextEditingController();
  final _regionIdController = TextEditingController();
  final _areaIdController = TextEditingController();
  final _brandIdsController = TextEditingController();
  String _type = 'Distributor';
  bool _isEditMode = false;

  @override
  void initState() {
    super.initState();
    if (widget.item != null) {
      _isEditMode = true;
      _businessNameController.text = widget.item.businessName;
      _businessTypeController.text = widget.item.businessType;
      _gstNoController.text = widget.item.gstNo;
      _addressController.text = widget.item.address;
      _pincodeController.text = widget.item.pincode;
      _nameController.text = widget.item.name;
      _mobileController.text = widget.item.mobile;
      _stateController.text = widget.item.state;
      _cityController.text = widget.item.city;
      _regionIdController.text = widget.item.regionId;
      _areaIdController.text = widget.item.areaId;
      _brandIdsController.text = widget.item.brands;
      _type = widget.item.type;
    }
  }

  @override
  void dispose() {
    _businessNameController.dispose();
    _businessTypeController.dispose();
    _gstNoController.dispose();
    _addressController.dispose();
    _pincodeController.dispose();
    _nameController.dispose();
    _mobileController.dispose();
    _stateController.dispose();
    _cityController.dispose();
    _regionIdController.dispose();
    _areaIdController.dispose();
    _brandIdsController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final data = {
        if (_isEditMode) 'id': widget.item.id,
        'business_name': _businessNameController.text,
        'business_type': _businessTypeController.text,
        'gst_no': _gstNoController.text,
        'address': _addressController.text,
        'pincode': _pincodeController.text,
        'name': _nameController.text,
        'mobile': _mobileController.text,
        'state': _stateController.text,
        'city': _cityController.text,
        'region_id': _regionIdController.text,
        'area_id': _areaIdController.text,
        'app_pk': '1',
        'bank_account_id': '2',
        'type': _type.toLowerCase(),
        'brand_ids': _brandIdsController.text,
        'user_id': '45',
      };

      context.read<AddDistributorBloc>().add(SubmitDistributor(data, _type));

      Navigator.pop(context);
    }
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditMode ? 'Edit ${_type}' : 'Add ${_type}', style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue[700],
      ),
      body: BlocListener<AddDistributorBloc, AddDistributorState>(
        listener: (context, state) {
          if (state is AddDistributorSuccess) {
            debugPrint("trilok>>>") ;

            debugPrint(state.message) ;

          ScaffoldMessenger.of(context).showSnackBar(

              SnackBar(
                content: Text(state.message, style: const TextStyle(color: Colors.white)),
                backgroundColor: Colors.green,
                behavior: SnackBarBehavior.floating,
              ),
            );
            Navigator.pop(context);
          } else if (state is AddDistributorFailure) {
            debugPrint("trilok>>>") ;

            debugPrint(state.error) ;

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error, style: const TextStyle(color: Colors.white)),
                backgroundColor: Colors.red,
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Padding(
              padding: EdgeInsets.all(constraints.maxWidth > 600 ? 24.0 : 16.0),
              child: Form(
                key: _formKey,
                child: AnimationLimiter(
                  child: ListView(
                    children: AnimationConfiguration.toStaggeredList(
                      duration: const Duration(milliseconds: 500),
                      childAnimationBuilder: (widget) => SlideAnimation(
                        horizontalOffset: 50.0,
                        child: FadeInAnimation(child: widget),
                      ),
                      children: [
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: DropdownButtonFormField<String>(
                            value: _type,
                            items: ['Distributor', 'Retailer']
                                .map((type) => DropdownMenuItem(value: type, child: Text(type)))
                                .toList(),
                            onChanged: (value) {
                              setState(() {
                                _type = value!;
                              });
                            },
                            decoration: InputDecoration(
                              labelText: 'Type',
                              prefixIcon: const Icon(Icons.category),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _businessNameController,
                            decoration: InputDecoration(
                              labelText: 'Business Name',
                              prefixIcon: const Icon(Icons.business),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                            validator: validateRequired,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _businessTypeController,
                            decoration: InputDecoration(
                              labelText: 'Business Type',
                              prefixIcon: const Icon(Icons.work),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                            validator: validateRequired,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _gstNoController,
                            decoration: InputDecoration(
                              labelText: 'GST Number',
                              prefixIcon: const Icon(Icons.receipt),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _addressController,
                            decoration: InputDecoration(
                              labelText: 'Address',
                              prefixIcon: const Icon(Icons.location_on),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                            validator: validateRequired,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _pincodeController,
                            decoration: InputDecoration(
                              labelText: 'Pincode',
                              prefixIcon: const Icon(Icons.pin_drop),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: 'Name',
                              prefixIcon: const Icon(Icons.person),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                            validator: validateRequired,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _mobileController,
                            decoration: InputDecoration(
                              labelText: 'Mobile',
                              prefixIcon: const Icon(Icons.phone),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                            keyboardType: TextInputType.phone,
                            validator: validateMobile,
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _stateController,
                            decoration: InputDecoration(
                              labelText: 'State',
                              prefixIcon: const Icon(Icons.map),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _cityController,
                            decoration: InputDecoration(
                              labelText: 'City',
                              prefixIcon: const Icon(Icons.location_city),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _regionIdController,
                            decoration: InputDecoration(
                              labelText: 'Region ID',
                              prefixIcon: const Icon(Icons.domain),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _areaIdController,
                            decoration: InputDecoration(
                              labelText: 'Area ID',
                              prefixIcon: const Icon(Icons.area_chart),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                          child: TextFormField(
                            controller: _brandIdsController,
                            decoration: InputDecoration(
                              labelText: 'Brand IDs (e.g., 21,22)',
                              prefixIcon: const Icon(Icons.local_offer),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                              filled: true,
                              fillColor: Colors.grey[200],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                      SizedBox(
                        width: constraints.maxWidth > 600 ? 400 : constraints.maxWidth * 0.9,
                        child: LoadingButton(
                          text: _isEditMode ? 'Update' : 'Add',
                          isLoading: context.watch<AddDistributorBloc>().state is AddDistributorSubmitting,
                          onPressed: _submitForm,
                        ),
                      ),


                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}