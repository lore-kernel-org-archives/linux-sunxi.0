Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814134;
	b=WYuqv2McsFvyByjN7zzmZP6ZsbtVTV2BWzqHRTy8eB5QjKq2gAJgWFJplBq1cVCUCwxV
	 pQa+El5rkM6FSCzhK+9BkLyUP0vVuMroxCQnAg9WzLNGdG2NLdRZ+834PD76ke2dqZgDT
	 Ev1bgXr81eMYiPKY137qDUND5pPPlLtCDn9VdXiylUWYppA6NEVmY6hoFUmgwISvKPYiT
	 DpQBBYJ/zZSME8vkTPsCiPe+14urK4euEqMW0n3eq2gym8Uj/SarrJK1VyP/Urv0vRAxx
	 j7IBkZdWxouysY2vZzvYRI4dpf/fpPu3q+vn38/w3IP3Y3jqrxmVRmzZvv7Nfla8wMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814134;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VE4fplxezRsvjCPuTN/GYl7AJmVj1MwEc18ViRR3HdA=;
	b=OaDk25Rqy5IQJb0gZBq/ViVDvgV5uQmtuDQxrXgijihBAn++nR0rSD8hUPosQyYZGg7r
	 ErtQMpulkCPAwpgHhbSERnkhr1IK7ztl9JWwpNotyTR75P1sXevETtb/yfkYdcigVPLfl
	 q6BwwZzFFduqHq/3X+WKC11s6eJB/B6DCzAsfXdkZxrf/OZIDmw6Mp+cCiXzudsmegH7A
	 oT4JXNErGi2OEVrOUllOwiPUAD0xESScBBZ6UNSVD66RNiaM0uidWYr1GyLQMRadQ9zt2
	 gd6E3Ms0swhAU1KHj2E8Zhvap38ytCbROqKuAAuecIa4JmwyJQCJYoRsUggoke977GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 019A3606A31D
	for <linux-sunxi@lists.linux.dev>; Wed,  9 Dec 2026 11:02:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 019A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xbDq5-000000000KA-35cf;
	Wed, 09 Dec 2026 11:02:09 +0000
Date: Wed, 9 Dec 2026 11:01:56 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] arm64: dts: allwinner:
 sun60i-a733-orangepi-4-pro: Enable SPI0 NOR flash
Message-ID: <axk1JHtU1-m1AoXf@makrotopia.org>
References: <20261130031840.3709230-1-alastair@d-silva.org>
 <20261130031840.3709230-3-alastair@d-silva.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130031840.3709230-3-alastair@d-silva.org>

Hi Alastair,

On Mon, Nov 30, 2026 at 02:18:39PM +1100, Alastair D'Silva wrote:
> +&pio {
> +	vcc-pc-supply = <&reg_bldo1>;
> +};
[...]
> +			reg_bldo1: bldo1 {
> +				regulator-name = "vcc-1v8-io";
[...]
> +		vcc-supply = <&reg_bldo1>;

as far as I can tell port C is not on BLDO1 on this board. The V1.3.2
schematic has BLDO1 (1.8 V) on the PE, PK and MCSI banks, and the
1.8 V rail of ports C and F on CLDO5. The vendor device tree agrees:
it uses BLDO1 for the camera pins (vind0, commented "vcc-pe",
"vcc-pk", "vcc-mcsi") and for PCIe 1.8 V and the I2C buses, and CLDO5
as the 1.8 V signalling supply of the SD card on port F
(vqmmc18sw-supply of sdc0).

Both rails are 1.8 V and always on, so the flash works either way
today, but the pin controller and the flash should name the rail that
actually feeds them:

	&pio {
		vcc-pc-supply = <&reg_cldo5>;
	};

	reg_cldo5: cldo5 {
		regulator-name = "vcc-1v8-pc-pf";
		regulator-min-microvolt = <1800000>;
		regulator-max-microvolt = <1800000>;
		regulator-always-on;
	};

with vcc-supply = <&reg_cldo5> on the flash node. The flash's own VCC
pin I have not traced; if your schematic shows it on another rail,
that one should go there instead.

Once the A733 DMA controller has a node, the SPI0 node can take
dmas = <&dma 23>, <&dma 23> (request line 23 in the vendor DMA map);
that is what our tree carries.

Thanks,
Daniel
