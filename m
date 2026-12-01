Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=119.15.109.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160091;
	b=XSQh/DgPdE7xGz4/uPgHBw66GpDuOVrEtQ/XRksaXwaOwc3NhdSDmP17oyQoXBf8Hbzw
	 W3FvVwNn3i5ZYarz0VipZIX8hM6+X1YewB+VYI9/ldEoLZzrid9jx0um8lfrx8rRdM2Uc
	 jVByBr3OejoFrZSGiqFHZMmGZJ7g81xGP1Hs1uEUuTOjrdKQ1oe9hwed6+7Q+2m4Gl1Rb
	 ANFOPUA53lYqB+m9rv9GuwArjZi1RYQxPXRk3qhqWtyfXfi39PpWkpISrI13Ew3rPL8R9
	 0hrpv0jTebv11bcyaYYrpmX5qnAPcc7bsoJah3EQnjndSDR/UtkXETg208/tMnU7PBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160091;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xD2awqU8fZYDX3FaVp/Kif/qPmMZOim3ZeBpzr4Te00=;
	b=PA2tH3XRBCxZZWiNlJMgKUI1zInW3qpZ83Cbyc9oyov1hJz98AMpN7Tcy0kS77DLmK/4
	 LzimlvgpgtmbagadEQLfHucginvEqIvTpATZ/57VpYSU3sqFco6n14/SrQaShwDRV2poR
	 E5D4sKrikLNZ80HLcLk30IbCzsWMAyQ8PKUc/Iz3aKS/CsMYGs2ugCM42ACOqdC1m546z
	 SAoVE6pofwwVghI4+boOCUNHSeSi4TO5g/j6sHaz7xWL4BBEvzzSKdorITMuETcdNwb01
	 +eyOln5zShE+tQsk1pqRkxmUVEtTAGp9bYW0l7OvU9TuN57gOaN3lOybE2qA9oGMk5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=d-silva.org;
	spf=pass smtp.mailfrom=d-silva.org;
	dkim=pass header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=zQDEJ07D;
	arc=none smtp.remote-ip=119.15.109.137
Received: from www.nmnhosting.com (watt.d-silva.org [119.15.109.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4278F606A322
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 21:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4278F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=d-silva.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=d-silva.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=zQDEJ07D
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id DFDC64016A;
	Wed,  2 Dec 2026 08:21:18 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796160078;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=xD2awqU8fZYDX3FaVp/Kif/qPmMZOim3ZeBpzr4Te00=;
	b=zQDEJ07DB1+JsMPymSbzrsDsUqQFAoAeuCY/DU86Rj4PzETI0gEgzZohFrAXV79RJQefdf
	rKBeq2em+fFy+YNWtPwfPY03bYRdRXpy/anKC2WuL51o9Yc7dm6pgCJuPVI4bKq45lqlsU
	QniJUPsZ/PAMNafh6cByJkTHjr5QX3f6O/SQxpvZo+dzNchVYt0zGqkNp7+3N2fJXD+WvM
	IcR96ZHNGejFfc0rKw+txWLMOl91qgOpn1Leb0E3ZvW31qrpmKN7dJ1H5wjVpEBnDrOz8K
	tjD3LWRg3AKtEA6s0CRNu28whEoWzKHQvqXJ4K8JG0yhvhrSLS5zj8PhHRuSzg==
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: linux-serial@vger.kernel.org,
	gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andriy.shevchenko@linux.intel.com,
	ilpo.jarvinen@linux.intel.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Andre Przywara <andre.przywara@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v3] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
Date: Wed,  2 Dec 2026 08:21:18 +1100
Message-ID: <20261201212118.1769978-1-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Tue,  1 Dec 2026 07:50:34 -0300, Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com> wrote:
> The Allwinner A733 UART is a DesignWare APB UART, but it needs
> SoC-specific handling so the driver can avoid stopping its clock during
> termios changes.
>
> Add an A733-specific compatible, with "snps,dw-apb-uart" as the
> fallback.
>
> Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
> Acked-by: Conor Dooley <conor.dooley@microchip.com>
> Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
> Reviewed-by: Andre Przywara <andre.przywara@arm.com>
> ---
> v3: send the binding on its own, as Andre suggested. The patch is
> unchanged from v2 3/4 and carries the tags given there. The driver
> patches wait for James's divisor fix [1].
>
> v2: https://lore.kernel.org/all/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com/
> [1] https://lore.kernel.org/all/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com/
>
>  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> index e2ca126d58ba..532392dd54cf 100644
> --- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> +++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
> @@ -60,6 +60,7 @@ properties:
>            - const: renesas,rzn1-uart
>        - items:
>            - enum:
> +              - allwinner,sun60i-a733-uart
>                - anlogic,dr1v90-uart
>                - brcm,bcm11351-dw-apb-uart
>                - brcm,bcm21664-dw-apb-uart
> -- 
> 2.43.0
>

Tested on Xunlong OrangePi 4 Pro V1.3.2 (Allwinner A733) using the
"allwinner,sun60i-a733-uart" compatible on UART0 (2500000.serial, ttyS0):
- Transferred 2,096,508 bytes over ttyS0 at 115200 baud with echo enabled
  and verified an exact CRC32 match (97c6ee5d) on the board.

Tested-by: Alastair D'Silva <alastair@d-silva.org> # OrangePi 4 Pro
