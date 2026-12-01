Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122248;
	b=FryB6k82H3dfE/zGSgEbi0758GGY9jEw+jWPoN3onub+0haDXfEgoKfkJxpmRRn8NhOq
	 O6Ykb1tFHU73w5XvZmmKcam8ekiSSfPDs0QGhamVmxIkPoju1ztVyv45/HTz6ib7MCvnc
	 qayjXQe/am9jwJ0vUaLgz0ep8vaNojsPXIHcDPJD5YcgkUz6YtZnLengpOdBba7Gnqj2O
	 h9+9EICpI0On93wINKh/lZ9iKdFQA0R8LJWytM2wfIJfJUAelz1ccUne7KpEl8mbQ1ZIo
	 HLWvIcr6THT8kPl29yIlNkoX+lCjd7GbYYtTe5Glv8sXBpFya9EeuLQsXkT/M2Lt2Ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
	b=2vMltj9kp6Jmcsn8zv6RqFNGbqj2UvEPghZuVaEF/A3gZUuZg4XH9eCmCw58eOWbdG3p
	 dQAb8h7ADZNgqafZjFeybChx5qCT/X78ZuZylmnYM/KaUwpnojSljy0dPEER7EbzQ6MHC
	 brFGWWIuIw1a41lajc97Dt8XPrmy45aRNzQ8ckcGQ+FOveKxudWqJtzU+GbtdFHF4EQmr
	 Sou8wUmNEu5AlprGITIV30Jma/UkPX5/Z38AbJQigv54heXdnUljSuNuE7bleF7bmlSiZ
	 5zNseTZPJl1UskhkBq6RfaqHRlFgpS75zBUGYeCVVvaaLGg5r4VioNoKWVKe1rCk8gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="k0+u/SLk";
	arc=none smtp.remote-ip=209.85.221.174
Received: from mail-vk1-f174.google.com (mail-vk1-f174.google.com [209.85.221.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D940606A31A
	for <linux-sunxi@lists.linux.dev>; Tue,  1 Dec 2026 10:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D940606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k0+u/SLk
Received: by mail-vk1-f174.google.com with SMTP id 71dfb90a1353d-5ea969fafeeso3998476e0c.0
        for <linux-sunxi@lists.linux.dev>; Tue, 01 Dec 2026 02:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122247; x=1796727047; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
        b=k0+u/SLk32ioqlCkzDDWQE9iCV3t97bcISs+21T4mcYM6UuRnaW6EiI+ZEQsR4M52o
         +oEeTDw1a1+hAePzE6hnMYpqcw54vy5jMaUKmq0OEe4e00etm1Jkt0DsqMTSc1yMLHsl
         PYf3jxMROZjGM7oeupqeLSqMsWx62hOqvKyV/1seXIJOEl/zhf9mAUUiIiSbiMS50YZu
         AtpU9QLLNCXTwsh/c5cVbgA9T1+xJCYkYd3An5COFuUj7WSLKt9wUZ7Lp9+REahOWbku
         4IaxJPWAln5/pRPvWn+xLZ7hrwRQKe1FWCXjlanE1c+cGU5Fe3EKQSJ9kcNVGlbml7UH
         KfxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122247; x=1796727047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
        b=MxcgO0QmOouItQJraiK7CvKIXQ5NrVCmz7aMaCBmFnUw+Ge/WWBlv7466qwUW9sjQW
         8UMTgik0vMB4Ajw2NY4KslFxVXqJG58U9TNvfIfb3vBAWTt5Vyso3pzfO17lV7xcPmaE
         ig/3A/veKR059BxhtFWxT5ckFtkLnSpdVTKrcQzZIvieujlRJmfHrBeFsgaWuPmYK/89
         rPTPwbxbTLFjN7Hi3eawiJ3Kgg90WyqFnCtdCig7xWkD0USHUdbZCN8CYbCIH+yQ21r4
         qxlaWEe897nOX7Wkr0113MybsXrJMqKtUnFvXzXeVIT1xyJBvPza9cwst9gbrERBrqPS
         5/Dg==
X-Forwarded-Encrypted: i=1; AL+hErG2XKpHkww9b9QL4oKUBAdxsTqZHmK4QVY6tk2MQkV+lHwgs0bCuxeu0bOaAZkLJBk447TMs2aeQOA1QQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8jNvk0HtTFAR1TGNZIZHQBOE+E6xaWbgkNv3Qv5sizdKcTgM1x
	t3Oo9Ukdjsy9ro0efP+nlOkh8RoR9/DUCZdmeseHuCLblBgfU52Wawns
X-Gm-Gg: AZFdTZfRzAqkH1JOXqMYzCsI9pd3t8cbSVVobm1KY0vpth+rZGYvJSZRLpPiHIIcrxK
	ObQ9MGhg9baEF3pG9NSvMZuphO6WWUQ0kZC2ajShZWAAWDk1rpi7HYK1nWEuJE7X7YvnDSP3N/j
	eIBl31ir9xT8OJb6QZ4z8on1AVeqygAwNTVlSHSxEAfUP6dbaSE4/qeBbkYXQQ5k02upKahfYM9
	IIogyIhexjG7nbuzLrLukvFD6Ut8wsUCoiEOxw50aL7wcYFqEw5i4qy0AjU8nTOCpPIgZal6QeB
	h0AgbPS5JeyT1er8ZJXaItGQ3qVLP/xDo+EvQc65kHfWzlByyrD5w7fxA9f0YhiSn01d0l6NjCb
	ScgH1cYTyp1pUB9nxjTu+jLecqykMgV+k0cpJ/Iu5Y9idOh147Vj2blgULlBoOs2mZCpgyWZzMO
	9k7XY/FqGIO3iXWp4GRWfhwQClFlkPP3aUoQ9EJgffC5Px71jl767576mVgC917dCwfxXwFtVYY
	Pkod9fOepsgBicm0zn2u01/zGOilclx4AO78WjplUTAspq6Ryv34orS4ZYw5vwYf9tAEF47fH2r
	d549czP/d6NX4ODmacRie3Je7vyzxOQu7VUGzlBOflVQ4qYuq63kMvt109MTp+K4CYLtDIkso/3
	mxibR10QHqVjxA80/MzOkTbgyBfH4sqP8oXiO/dnaHFUEYsSW
X-Received: by 2002:a05:6122:338d:b0:5ea:bfba:f540 with SMTP id 71dfb90a1353d-5ee8adf0e25mr25035593e0c.1.1796122247255;
        Tue, 01 Dec 2026 02:50:47 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:e1d2:86ee:e41b:f19e])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b42f564sm36291404e0c.2.2026.12.01.02.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:50:46 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: linux-serial@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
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
Subject: [PATCH v3] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
Date: Tue,  1 Dec 2026 07:50:34 -0300
Message-ID: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Allwinner A733 UART is a DesignWare APB UART, but it needs
SoC-specific handling so the driver can avoid stopping its clock during
termios changes.

Add an A733-specific compatible, with "snps,dw-apb-uart" as the
fallback.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
v3: send the binding on its own, as Andre suggested. The patch is
unchanged from v2 3/4 and carries the tags given there. The driver
patches wait for James's divisor fix [1].

v2: https://lore.kernel.org/all/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com/
[1] https://lore.kernel.org/all/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com/

 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..532392dd54cf 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun60i-a733-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart
-- 
2.43.0

