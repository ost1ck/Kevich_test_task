import 'package:flutter/material.dart';
import 'package:weather_app/services/weather_service.dart';

class CitySearch extends StatelessWidget {

  final Function(String) onCitySelected;

  const CitySearch ({super.key, required this.onCitySelected});

  @override
  Widget build (BuildContext context){
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

      child: Autocomplete<String>(
        optionsBuilder: (TextEditingValue textEditingValue) async{

          if(textEditingValue.text.length < 3) {
            return const Iterable<String>.empty();
          }
          return await WeatherService().fetchCitySuggestions(textEditingValue.text);
        },
        onSelected: (String selection){
          Future.microtask(() => onCitySelected(selection));
        },
        
        fieldViewBuilder: (context, controller, focusNode, onEditingComplate){
          return TextField(
            controller: controller,
            focusNode: focusNode,
            cursorColor: Colors.grey,
            
            style: const TextStyle(color: Colors.black),
            decoration: InputDecoration(
              filled:true,
              fillColor: Colors.white,
              hintText: 'Input City',
              hintStyle: const TextStyle(color: Colors.grey),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              suffixIcon: const Icon(Icons.search, color: Colors.grey),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(100),
                // borderSide: BorderSide.,
              ),

              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100),
                  borderSide: BorderSide.none
              ),
            ),
          );
        },
      )
    );
  }
}