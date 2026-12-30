# Redmine Local Avatars plugin
#
# Copyright (C) 2010  Andrew Chaika, Luca Pireddu
# 
# This program is free software; you can redistribute it and/or
# modify it under the terms of the GNU General Public License
# as published by the Free Software Foundation; either version 2
# of the License, or (at your option) any later version.
# 
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
# 
# You should have received a copy of the GNU General Public License
# along with this program; if not, write to the Free Software
# Foundation, Inc., 51 Franklin Street, Fifth Floor, Boston, MA  02110-1301, USA.


  module ApplicationHelperAvatarPatch

    def self.included(base) # :nodoc:    
      base.class_eval do
        alias_method :avatar_without_local, :avatar
        alias_method :avatar, :avatar_with_local
      end
    end


		def avatar_with_local(user, options = { })
			if user.is_a?(User)then
				av = user.attachments.find_by_description 'avatar'
				if av then
					image_url = local_avatar_path(user)
					size = options[:size] || "24"
					# keep the same classes as core (e.g. "gravatar avatar avatar-child")
					css_class = ['gravatar', 'avatar', options[:class]].compact.join(' ')
					title = options[:title] || user.name
					return image_tag(image_url, :class => css_class, :title => title, :width => size, :height => size)
				end
			end
			avatar_without_local(user, options)
		end


  end

AvatarsHelper.include(ApplicationHelperAvatarPatch)