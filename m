Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796924299;
	b=D9ncftGyLqFcD/nMAMne8Jo3Q6E2quk19wjU6GcvGSnhs/jCu0PIzHHUz0hOKBFuAUll
	 kpbhQcA+cZ4CQ6BpRnpysNbebm7eiByZ4hanhEvDsR2xP2C2YpWk8KVmEf+YJe3R8UYF1
	 4JdC0kiXQgaLavOA2NpbY45L/j9whjLS71u6PMbZ2bm4UeOsFi9nj5/b6GHxEXI4PKIbb
	 uD2Md4GFxCtEG9nyXmLGF60ojAzGOzfW9M6xeGJQUFBZ16Yrbqtc5Ax+IdEn5vz17qFKl
	 MgGrX9yvssDoqAliVUjE3R+v7qVmIt+J0TAIA5KLOj8CpXIFDnyo7rANeDQ4NCLsjkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796924299;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=/nFMaI6055OvbilcUMTu9gGTYLeOhDhwDbrmimiF7mc=;
	b=x7B8cH9CgmGv6VtjiKzjyU8HyL/dRAS7/rwWPr2+leKS10chnyglNoymLoITw+VLjf2P
	 mjdZhlf8h22GnIMPXbnHtQawH8WW6JuV+RxcOt3wxc5hOhhjdaxWckCk51PMf381FLupL
	 YCKfDB91ayRt3Z8oRp+bIY61XyIE0r9zTkLoqw0PRM2+azkDrK85ZgASVyM4tE+64KL07
	 eJFwqSw21T1UglCgnjwrmvMSU3xJUXD76U7TLkjuDTH2hRJXllGsk+j6hudM1AUXFuxei
	 xgAYc5QHBnDRxyVXFk0SSlc3pyOMNbTERXNJR+Xs0iaVgdG9ZxCJRA4YZysWV+6TwMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUrTig0z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D8A606A32F;
	Thu, 10 Dec 2026 17:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RUrTig0z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDF1D1F00A1A;
	Thu, 10 Dec 2026 17:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796924298;
	bh=/nFMaI6055OvbilcUMTu9gGTYLeOhDhwDbrmimiF7mc=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=RUrTig0zJ26LLal3wnj6lndj+qNkQiURXdZ6y/tetxHxdlZZIoirChFxAZpyfozWn
	 NLYNOyKtBeoZp4hHeWphEveEcHDBPRk6h8j2IN+bQla7j2cFHML89FW2Ws1vVLGpNh
	 mW4B9DF+u1HgPwTNjEnXUuD/0FyBM1+HMqp5fjIi2y2uxNwEbGw5uiZJJNe944sLuR
	 ADun82APSWbmxXYh8DlMzvJ6n/aFxJs9+g/YTo2Nn3WX6Ve0GXydbFPJF+77qPMXDn
	 fbXFor2WvWtGA538sgNnP/NUPebnMKm+7KPRDD3UmZgTIl6Y+IypT5LnoaEGq/aZ4h
	 1XEIZJKIow22A==
From: Chen-Yu Tsai <wens@kernel.org>
To: Jernej Skrabec <jernej@kernel.org>, 
 Samuel Holland <samuel@sholland.org>, Chen-Yu Tsai <wens@kernel.org>
Cc: Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Cristian Filipescu <filipescu.cristian@gmail.com>, 
 =?utf-8?q?Ond=C5=99ej_Jirman?= <megi@xff.cz>, 
 =?utf-8?q?Cl=C3=A9ment_P=C3=A9ron?= <peron.clem@gmail.com>, 
 Jagan Teki <jagan@edgeble.ai>
In-Reply-To: <20261204171319.745792-1-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
Subject: Re: [PATCH 0/9] arm64: dts: allwinner: h6: orangepi: Common dtsi
 cleanups
Message-Id: <179692429672.3450518.13921084509974728217.b4-ty@kernel.org>
Date: Fri, 11 Dec 2026 01:38:16 +0800
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.2

On Sat, 05 Dec 2026 01:12:50 +0800, Chen-Yu Tsai wrote:
> This series is a set of cleanups for the Allwinner H6 Orange Pi boards
> (One Plus, Lite 2, 3, and 3 LTS) to reuse the common
> sun50i-h6-orangepi.dtsi file as much as possible and fix discrepancies
> and board differences found when checking all four schematics.
> 
> Specifically, the series:
> - Converts sun50i-h6-orangepi-3.dts to include sun50i-h6-orangepi.dtsi
>   instead of duplicating most of it.
> - Moves board-specific AXP805 regulators out of the common .dtsi
>   (CLDO2/CLDO3 to Lite 2; ALDO3 to Orange Pi 3 and 3 LTS) and drops the
>   leftover One Plus model/compatible from the .dtsi.
> - Fixes pio vcc-pg-supply in the common .dtsi from ALDO1 (3.3 V) to
>   BLDO3 (1.8 V) to match the One Plus, Lite 2, and 3 LTS schematics.
> - Moves common hardware properties into the .dtsi: HDMI hvcc-supply
>   (BLDO2), per-LED pinctrl selecting the weakest 10 mA drive strength
>   (all four boards wire both LEDs to ground without series resistors),
>   and cpu-supply on cpu1-cpu3.
> - Drops unused usb0_id_det-gpios (all four boards force USB0 to host
>   mode and Port C lacks IRQ support, causing unnecessary polling),
>   leaving an inline comment documenting the pins.
> 
> [...]

Applied to sunxi/dt-for-7.5 in sunxi, thanks!

[1/9] arm64: dts: allwinner: h6: orangepi-3: Use common sun50i-h6-orangepi.dtsi
      https://git.kernel.org/sunxi/linux/c/0bca64c54f5d
[2/9] arm64: dts: allwinner: h6: orangepi: Move CLDO2/CLDO3 to Lite 2
      https://git.kernel.org/sunxi/linux/c/ac0b7f75f1eb
[3/9] arm64: dts: allwinner: h6: orangepi: Fix VCC-PG supply in common dtsi
      https://git.kernel.org/sunxi/linux/c/66d9ebe24b2d
[4/9] arm64: dts: allwinner: h6: orangepi: Move HDMI hvcc-supply to common dtsi
      https://git.kernel.org/sunxi/linux/c/448e61bf216d
[5/9] arm64: dts: allwinner: h6: orangepi: Move LED pinctrl to common dtsi
      https://git.kernel.org/sunxi/linux/c/6d4173091b35
[6/9] arm64: dts: allwinner: h6: orangepi: Add cpu-supply to all CPU cores
      https://git.kernel.org/sunxi/linux/c/c753d75177e6
[7/9] arm64: dts: allwinner: h6: orangepi: Drop unused usb0_id_det-gpios
      https://git.kernel.org/sunxi/linux/c/c2b868e6f3c3
[8/9] arm64: dts: allwinner: h6: orangepi: Drop board model and compatible from dtsi
      https://git.kernel.org/sunxi/linux/c/be721d2776e8
[9/9] arm64: dts: allwinner: h6: orangepi: Move ALDO3 to Orange Pi 3 and 3 LTS
      https://git.kernel.org/sunxi/linux/c/36f8ec4c77f6

Best regards,
-- 
Chen-Yu Tsai <wens@kernel.org>

