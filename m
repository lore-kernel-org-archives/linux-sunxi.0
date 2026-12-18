Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574975;
	b=QJeELC55GJcEaspagr1Y7ECTP6ImBuj5ndBx6a8drO3eYJXF8NNOW0CfZ9D1rd06FyJ3
	 CGe7RN7uN8a4ziU+IwW02WHbvRM3oBLqJXVy0Xi04P+upaJ2m9o8hdsSjt0ymyH3k+U6b
	 P1pu4VXk07eazSauW19439SiC9KggxwaEQARZlnsUwrIDuGUBsHQ3XJ4SwiI9sSq44nR+
	 i8+DMuc3r+wt12MG6g7CBNCjiI2vpyE7DPFXcbhDI/E5GE6AQUdib/CEnUmNXPXZo8Ee/
	 YmxUg05e9zfwz9kXUBSo7xPfw6QaHljm+ZzKLuChV2KLTU1W24PZnFB5FgCOv3id2OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574975;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=52lqrl/q8U7FhZCSnGQ9ckrmb7WU5xEP1pOfE8r6Z8k=;
	b=gCq1PNwUdDZxTJLvojpQRGWVI+SoNwdUZU7HkVqusRVQEDmZKy6XhzQeFC359JVmNJtw
	 NTl11Et0jTO8pqN0KIb1gkwE3oYDw3eB33RQUKIvjFuBySFTK+eS3q8LjJAFQfEg+W46q
	 69L/2E1mAWqeK0EIWFPcRPMcL6nFarXuo4mMH8G5OKiaeU3moGq6etYti7Zt+B4AR1xtQ
	 7BKIYAzABl0N0URZeeKMErleK0WhcjFgsxI6t+j0uPL5KhraqeL76iUp6o6nhN+y7GND2
	 6DWHPAeEkgXRSOkzxrOwbJFpTGbmGrVaoaz7eqN/w8cvvTWuUjoOGor0Jd/o93qW/iQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtrRw7bb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A335C606A331;
	Fri, 18 Dec 2026 06:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZtrRw7bb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 569C81F000DA;
	Fri, 18 Dec 2026 06:22:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797574975;
	bh=52lqrl/q8U7FhZCSnGQ9ckrmb7WU5xEP1pOfE8r6Z8k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ZtrRw7bbOCDvyY8qxjiQrmCY9XaKwTboNcP8g0Oo45857ngjsK/Y9kN4f5ddDops6
	 rxN+Hxp14wZ0PwGSPA92nQUKTwPosJ0mSYd8HCoAtV8sK5z4aN+pawWE7ndwkdOKGK
	 /wpWYj1Cry1j0NK7Q+6qp2ms6w4HpY66+Bn+k8eKPr/SegcYdMo4a6GB/2wAHWU/Ly
	 UYoZkVwosRX3m0ZYLVfbwaNDWR/ccFM2xezVb12dBID38rqaqffGR4Fg2SeQtnHo+l
	 wO6IuiDgjfujvRXf20KAr63X/N23QGyZI91ew531hSsgf3Pb3x4+SDfUu2b4N1rYSC
	 /Fk9Y3vyFQ1Sw==
Date: Fri, 18 Dec 2026 07:22:51 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, Enzo Adriano <enzo.adriano.code@gmail.com>, 
	linux-sunxi@lists.linux.dev, Rob Herring <robh@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Alan Stern <stern@rowland.harvard.edu>, Samuel Holland <samuel@sholland.org>, 
	Maxime Ripard <mripard@kernel.org>, linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Daniel Golle <daniel@makrotopia.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, linux-usb@vger.kernel.org
Subject: Re: [PATCH v3 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and OHCI
Message-ID: <20261218-thundering-automatic-sheep-e2ae79@quoll>
References: <20261213013127.3204917-1-alastair@d-silva.org>
 <20261213013127.3204917-2-alastair@d-silva.org>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261213013127.3204917-2-alastair@d-silva.org>


On Sun, 13 Dec 2026 12:31:20 +1100, Alastair D'Silva wrote:
> Add dedicated schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> controllers.
> 
> The A733 EHCI controller requires five clocks (USB subsystem AHB,
> companion OHCI AHB, EHCI AHB, companion OHCI 12 MHz, and MSI-Lite2 MBUS
> DMA) and two resets. The OHCI controller requires four clocks and one
> reset.
> 
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../usb/allwinner,sun60i-a733-ehci.yaml       | 77 +++++++++++++++++++
>  .../usb/allwinner,sun60i-a733-ohci.yaml       | 72 +++++++++++++++++
>  2 files changed, 149 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
>  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




