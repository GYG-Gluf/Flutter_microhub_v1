import 'package:country_pickers/country.dart';
import 'package:country_pickers/country_pickers.dart';
import 'package:flutter/material.dart';
import '../../resources/values_manager.dart';

class AppCountryPicker extends StatelessWidget {
  const AppCountryPicker({
    super.key,
    required this.countryCode,
    required this.phoneCode,
    required this.onChange,
  });
  final String countryCode;
  final String phoneCode;

  final Function(String countryCode, String phoneCode) onChange;

  Widget _buildDropdownItem(Country country) => country.isoCode == "IL"
      ? SizedBox()
      : Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSize.s3),
              child: CountryPickerUtils.getDefaultFlagImage(country),
            ),
            const SizedBox(
              width: 2,
            ),
            Text("+${country.phoneCode}(${country.isoCode})"),
          ],
        );

  @override
  Widget build(BuildContext context) {
    // final List<String> availableCountries = ["EG", "SA"];

    return Padding(
      padding: const EdgeInsets.only(left: AppPadding.p20),
      child: CountryPickerDropdown(
        initialValue: countryCode,
        itemBuilder: _buildDropdownItem,
        itemFilter: (country) => !country.isoCode.contains("IL"),
        sortComparator: (Country a, Country b) =>
            a.isoCode.compareTo(b.isoCode),
        onValuePicked: (Country country) {
          onChange.call(country.isoCode.toLowerCase(), country.phoneCode);
        },
      ),
    );
  }
}
