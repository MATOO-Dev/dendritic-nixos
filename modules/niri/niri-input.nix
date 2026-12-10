{
	flake.modules.niri.input = {
		settings = {
			input = {
				keyboard.xkb.layout = "eu";

				warp-mouse-to-focus = _: {};

				focus-follows-mouse = _: {
					props.max-scroll-amount = "0%";
				};

				mouse.accel-profile = "flat";

				touchpad = {
					tap = _: {};
					accel-profile = "flat";
					# disable while typing
					dwt = _: {};
					# tap and drag
					drag = true;
					# keep drag when repositioning finger
					drag-lock = _: {};
				};
			};

			cursor = {
				# xcursor-size = 24; # default 24
				xcursor-size = 20; # default 24
				# hide-when-typing = _: {};
				# hide-after-inactive-ms = 0;
			};
		};
	};
}
