import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:ghoroa_mart/app/asset_paths.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget{
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
         
      padding: const EdgeInsets.only(right: 16),
      child: AppBar(
        
        title: SvgPicture.asset(AssetPaths.logoNavSvg,width:190),
      
        actions: [
              _buildIconButton(icon: Icons.person, onTap: (){}),
              SizedBox(width:12),
              _buildIconButton(icon: Icons.call, onTap: (){}),
              SizedBox(width:12),
              _buildIconButton(icon: Icons.notifications, onTap: (){})
        ],
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required VoidCallback onTap
  }){
    return GestureDetector(
      onTap: onTap,
      child: CircleAvatar(
        radius: 16,
        backgroundColor: Colors.grey.withAlpha(5),
        child: Icon(icon, color: Colors.grey,),
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}