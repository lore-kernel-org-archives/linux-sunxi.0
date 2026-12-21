Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797813049;
	b=jKY//E1GN37jReE8YWPvsdwMl/8HRqUGC9EWsMdWQ9C47TVWPYOW7rC8H13+zjKlJjxP
	 bmDAiypGe2pOqHsizdPqo3CAvzpzrJ7tC7c7pcFhzBznj6XodUPWJ5kNJMvgDIr3UO8o5
	 Aea6P69yvy2EhBMndPqXYDwwszQJWeeDH/d2cM/eSUw3b9HjjgZtbxYcQo3ZtjGbPVjXW
	 QjgKK4Tc2sn24DShunk5hnOcgi8aoIJM/HBXlPvbBxH59/A32MWRTJgEczUWq2AP1Cs2p
	 idqMUbICSGw+sml6oVCD2beTjPxUCqQ3h7b7bB95cL4HNMWAfn/+dc4WH2gQNackCYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813049;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cz6ABRpcVxBeOsEySJims+2iWUz4aiFzb515WQm9ZaI=;
	b=nFIQ0pFVrBzocMmRUUz8a0C1DIop+1bdM+1DdhT5xs0RiImTi86Ro/k1OUQBi9kwxstX
	 VDUMQ6ALoESsoRY1o3R3/pvI/x16xUVbpgHMsQx5dFc1v6jsdfNmFXJhy270pvTO8cMyl
	 QMcu7aSllyV8GoSwg+K8eGRDaBUQo5+u9NGatGn41T84Qu/fAeIDM0Zc46bDFAG+zDzuk
	 jE7O9OqwZC5bzLcqaZ+NiLEkJXUfPQY7MU0hH0XhuthAwwVtYhXqISQDar8Ps08gJY5WR
	 +Y8nuC4l4h0Q8cfOqBseS4lqgA8Q9B2++4yFfWheNgsPsfpUtxwZBgvw9JuyqiTV8GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="BKx/yJkk";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80ECA606A32F
	for <linux-sunxi@lists.linux.dev>; Mon, 21 Dec 2026 00:30:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80ECA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BKx/yJkk
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DD3151477;
	Sun, 20 Dec 2026 16:30:38 -0800 (PST)
Received: from ryzen.lan (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 59B0A3F85F;
	Sun, 20 Dec 2026 16:30:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797813041; bh=I0xk92/clyh4SBGApjV0gj0bD0BQAEekJR1o8HtRXb0=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=BKx/yJkkmTAw9B99yCZ/EimWfsIgOxwiegFBCgpaUJRXmLrztzCSg0oy9XDsSUfYy
	 RzHuCLsG1aQNrr4XvZUVBl8+batyAd0gCrb6/kS9LCVFbuDOlKKBK8OSgKrgf/Ea1z
	 Ey1LKfW5GUvSSieqCJIPHgCDSQV9NeuF1HQjbABI=
Date: Mon, 21 Dec 2026 01:29:58 +0100
From: Andre Przywara <andre.przywara@arm.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec
 <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, Greg
 Kroah-Hartman <gregkh@linuxfoundation.org>, Alan Stern
 <stern@rowland.harvard.edu>, Rob Herring <robh@kernel.org>, Krzysztof
 Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Vinicius Eduardo Pedrosa <vinicius.eduardo.pedrosa@gmail.com>, Paulo
 =?UTF-8?B?Sm9zw6k=?= Rolim Braga Filho <paulojjj@gmail.com>, Arnd Bergmann
 <arnd@arndb.de>, linux-sunxi@lists.linux.dev, linux-usb@vger.kernel.org,
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/8] dt-bindings: usb: Add Allwinner A733 EHCI and
 OHCI
Message-ID: <20261221012958.49b9dcef@ryzen.lan>
In-Reply-To: <20261220223254.3478569-2-alastair@d-silva.org>
References: <20261220223254.3478569-1-alastair@d-silva.org>
	<20261220223254.3478569-2-alastair@d-silva.org>
Organization: Arm Ltd.
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.31; x86_64-slackware-linux-gnu)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 21 Dec 2026 09:32:47 +1100
Alastair D'Silva <alastair@d-silva.org> wrote:

Hi,

> Add schemas for the Allwinner A733 USB 2.0 EHCI and OHCI host
> controllers.
> 
> Each controller uses its peripheral clocks, resets, PHY, and the
> MSI-Lite2 power domain for MBUS DMA access.
> 
> Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
> ---
>  .../usb/allwinner,sun60i-a733-ehci.yaml       | 78 +++++++++++++++++++
>  .../usb/allwinner,sun60i-a733-ohci.yaml       | 73 +++++++++++++++++
>  2 files changed, 151 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
>  create mode 100644 Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
> 
> diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
> new file mode 100644
> index 000000000000..51d46b576b2c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ehci.yaml
> @@ -0,0 +1,78 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ehci.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Allwinner A733 USB EHCI Controller
> +
> +maintainers:
> +  - Alastair D'Silva <alastair@d-silva.org>
> +  - Chen-Yu Tsai <wens@kernel.org>
> +  - Jernej Skrabec <jernej.skrabec@gmail.com>
> +  - Samuel Holland <samuel@sholland.org>
> +
> +allOf:
> +  - $ref: usb-hcd.yaml#
> +
> +properties:
> +  compatible:
> +    const: allwinner,sun60i-a733-ehci
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: Companion OHCI AHB bus clock
> +      - description: EHCI AHB bus clock
> +      - description: Companion OHCI 12 MHz module clock

But having just three clocks would be supported by the existing generic
binding? So in this case Rob's comment on v2 to use a separate binding
wouldn't apply, since he was apparently aiming at not wanting to
support more than 4 clocks?

The fact that patches 2 and 3 do not add anything to the driver code
except the compatible seems to support that.

So can't we use the existing generic binding, add the platform
specific compatible, but keep the generic fallback? This would also
mean no driver changes at all - as we always did in the past with new
Allwinner SoCs, at least for the host controller part.

Cheers,
Andre

> +
> +  resets:
> +    items:
> +      - description: Companion OHCI AHB bus reset
> +      - description: EHCI AHB bus reset
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  phys:
> +    maxItems: 1
> +
> +  phy-names:
> +    const: usb
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - resets
> +  - interrupts
> +  - phys
> +  - phy-names
> +  - power-domains
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
> +
> +    usb@4200000 {
> +        compatible = "allwinner,sun60i-a733-ehci";
> +        reg = <0x04200000 0x100>;
> +        clocks = <&ccu CLK_BUS_OHCI1>,
> +                 <&ccu CLK_BUS_EHCI1>,
> +                 <&ccu CLK_USB_OHCI1>;
> +        resets = <&ccu RST_BUS_OHCI1>,
> +                 <&ccu RST_BUS_EHCI1>;
> +        interrupts = <GIC_SPI 159 IRQ_TYPE_LEVEL_HIGH 0>;
> +        phys = <&usbphy 1>;
> +        phy-names = "usb";
> +        power-domains = <&msi_lite2>;
> +    };
> diff --git a/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
> new file mode 100644
> index 000000000000..b8f23e8e532c
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/usb/allwinner,sun60i-a733-ohci.yaml
> @@ -0,0 +1,73 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/usb/allwinner,sun60i-a733-ohci.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Allwinner A733 USB OHCI Controller
> +
> +maintainers:
> +  - Alastair D'Silva <alastair@d-silva.org>
> +  - Chen-Yu Tsai <wens@kernel.org>
> +  - Jernej Skrabec <jernej.skrabec@gmail.com>
> +  - Samuel Holland <samuel@sholland.org>
> +
> +allOf:
> +  - $ref: usb-hcd.yaml#
> +
> +properties:
> +  compatible:
> +    const: allwinner,sun60i-a733-ohci
> +
> +  reg:
> +    maxItems: 1
> +
> +  clocks:
> +    items:
> +      - description: OHCI AHB bus clock
> +      - description: OHCI 12 MHz module clock
> +
> +  resets:
> +    maxItems: 1
> +
> +  interrupts:
> +    maxItems: 1
> +
> +  phys:
> +    maxItems: 1
> +
> +  phy-names:
> +    const: usb
> +
> +  power-domains:
> +    maxItems: 1
> +
> +required:
> +  - compatible
> +  - reg
> +  - clocks
> +  - resets
> +  - interrupts
> +  - phys
> +  - phy-names
> +  - power-domains
> +
> +unevaluatedProperties: false
> +
> +examples:
> +  - |
> +    #include <dt-bindings/clock/allwinner,sun60i-a733-ccu.h>
> +    #include <dt-bindings/interrupt-controller/arm-gic.h>
> +    #include <dt-bindings/reset/allwinner,sun60i-a733-ccu.h>
> +
> +    usb@4200400 {
> +        compatible = "allwinner,sun60i-a733-ohci";
> +        reg = <0x04200400 0x100>;
> +        clocks = <&ccu CLK_BUS_OHCI1>,
> +                 <&ccu CLK_USB_OHCI1>;
> +        resets = <&ccu RST_BUS_OHCI1>;
> +        interrupts = <GIC_SPI 160 IRQ_TYPE_LEVEL_HIGH 0>;
> +        phys = <&usbphy 1>;
> +        phy-names = "usb";
> +        power-domains = <&msi_lite2>;
> +    };

