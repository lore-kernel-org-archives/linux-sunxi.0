Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496828;
	b=eRqKJJfaD/+lNCvRcmvMzR2GHHQ37DTLyIqHKrxfKcRoIMCrNF+B0zPMN/yTqteCJt3+
	 lpYgWgO7iXd4eGfSSqvV4/x/vXwpNADGBUGkOUaxiV8HJf1MaMSLz/Ynk5ukvPURQwgWi
	 nYjbISJECNZ83FjKtahVVtyJWOtHHGooQ1y/YBcFp4Ulf/TB4OfyD7LHsgqPXVDjKqLkR
	 6WEOW6XKDeH9DSWkQrLGXHJEMOPRKJKK9Jx/Vd9jp2RCqs5Ljp6XSCZR6BNPGQu9LYHN+
	 0PoQZeVqsXnKhUPo4RmtISItg+SBu6f9IvLotslzDhJSk38x5RIAWXqe3BZbKZLejLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
	b=dFVel7AycPytYzYhXu1bCm8TqPrxhh/tnynB7Jb79qrGC4BlQw6X2QpmAibbNRJ9KfQo
	 TKRHtTwGKAlslHulh5dHgGPcJf8b8rK2l7roF3w7qp2nqEtvgrgFnrQF/632n212IV4t8
	 7DJw9GEQ4Dl9X1wqCE3W5AOxSQ1URc/sHoWw5XpyrvZL0U4kImvkzHsg17A4OLcjVTztO
	 dUDIDJ3m83DKPd+MiIT9W4YqlXghrB0KGxMw34Crr9qEvG9pnPfec0vtafh4YRYQFHB/o
	 GNH0lIJT6/MMAot7NCk/P0zKVhDms5NOd0uwziPtvsw+Rt0J4WfShNoA1OwM+ahfMAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkcPKHl9;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2F6606A6A9
	for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 08:40:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF2F6606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AkcPKHl9
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a32576da88so243955f8f.3
        for <linux-sunxi@lists.linux.dev>; Thu, 17 Dec 2026 00:40:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797496826; x=1798101626; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=AkcPKHl9+5dfbtunzBSqsM/kkbQ1APL+B/FZ+lT7/6QfoTZl2VzSPk60O728/1noIw
         Zq414jTW6OaNoUabDh7J5Iix5rRZcpoOfhilQaSnhOhzjyP0dPOub5h8P+gOfQ8APnoS
         2S9xDzapjlUmW1gXt3tLDQgpQxiFHJ8ade7M2ZDFwJJHiJyEKo8lyuE0UFr3FyHgD1BR
         M26hKFitikbBbbV2yIZT5vslrep/RB0qfMnQbweTJCHEUQtuHz3pfHt5BQTtDCc6TipL
         UJXFaW90C4NI8cEqGsVJvYJxsk8hkjqapcIeAh6zVokutSZyQKIu4G8CZgQIRwpZRz9Y
         vChA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496826; x=1798101626;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B56tibveVC6phLoI38koAYtZUCeDVAvsuZB9kVE3T0M=;
        b=QGDVHbCswBy0NlwiVjOIqA/ZQDHpfk+Cszs8OzyaGf0elUJXOYnrrY9dKpCdTJlW+F
         lulJs/JfvedephOVAwa8/RwBNDnwBOHlrPHO6ZuF3PUZ8ozpwwmLBbwPuOJb/gVxYQi7
         SN/uosC2QtVlVMupoiwrGbgYg0DrheEPbFMFGGv3DrgmllAQuHrsV3iBW2Van5NKjkzg
         orWQclB5dvfgUUW911yYrROmeVZWmlisOkp7eBc8zgY0BM2r2LgmfamzWIsg9TiEwY9T
         ZKLdPoeNhTPBZYmIuObIQaqUCsFpmkeO28H7QLBfpuozFjikrjZXE0XyWY3Eyr9RuE6o
         oiNw==
X-Forwarded-Encrypted: i=1; AL+hErE8ikLqS/ZIfIgYUvZvbQuMDG9qJx0DGEUHt39C7A5+m+mCmVB5OlqQZGCMXC9GkPSJLPvU5i4UkuMp0A==@lists.linux.dev
X-Gm-Message-State: AB4q+uF9QfvH96TsSZtAjNVGfZdYaddnVsiLCAmXRJtoC7xsTkfttS6H
	mFYmMyjED3G6cwqQeEsyp9AEkpkDP8MBaJeyc0WAxjreGTpqeZX3wq/U
X-Gm-Gg: AZFdTZf4wTqQUlpRGyrwyS4TgxKTE63YduTOZ8BDv0vCJ3XyU6g3Xwm0rf+OA9HgTLp
	mvnF/6pkhHqnUsJA6N6fXsYeuV42PJa8EWRUkssRXRihbjBeLuS6IvNj6IYeb0C4FQICe5qRpdS
	IARbMQOoC7KAp8fWEkeO0yKzrnCNfb3wpyEvu4Cf5NTEV49w8kgwrziCUXjU5h6H8oFgqK3C9pz
	84Rci5Z3mgsioLdpAobKaysuV9ZMuHuS9OteRYmEH4JfoHnG8hecIJGjXwbYad99fcDDzzOFJzY
	sXesszh1W4ImEAb0Bqi9+tyJkXXDtyMz4G0I+EhjwuSy/itOXYyHhYwqCB3VbzI8wN84qtjQKqS
	ZXMZOoKPmLtWX1eDojVNpoGGINBKZ4evJHBCQgF6bStU0KctwgkEskQ7NUedu3jqxRl6f0e3ssX
	/xWSRZfudS4WH/7rTsyRfI8ns6YcHS0c59FZeGDqEIsISv9HE1OwHZU4UwKtJRaxosQBIOBzwaH
	0Ck4/2cO35a9szSFfVuozY1YJzzImnMcLvwmnDMcctcS37FQrCxy1NX45ksE4F+PYCBTPAXUhGS
	7RecVhR4dt/jlc19QDIresBfZw5c/zs0/pn/wweQR67AdQDYrB6SwQUEe+9FOXSYnhpUiq4g
X-Received: by 2002:a05:600c:3f16:b0:4bc:c059:a34b with SMTP id 5b1f17b1804b1-4bd9e0b4054mr17848495e9.7.1797496826057;
        Thu, 17 Dec 2026 00:40:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm189737125e9.0.2026.12.17.00.40.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:40:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH 0/3] serial: 8250_dw: add the Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 09:40:20 +0100
Message-ID: <20261217084023.1714215-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The UARTs of the Allwinner D1, D1s, T113 and R528 are DesignWare APB
UARTs that do not implement the CPR register. 8250_dw then can't fix
the port type, so autoconfig() runs and finds a 16550A with a 16 byte
FIFO.

This series adds a compatible for these UARTs and a fixed CPR value in
8250_dw. On the T113-S3, UART0 has a 64 byte FIFO and UART1 to UART5
have 256 bytes: the manual says so, and TFL agrees. The value uses 64,
which fits all of them.

With a fixed type, autoconfig() no longer runs at boot, so these ports
also keep UART_CAP_NOTEMT. This fixes RS485 with a GPIO DE line on
these SoCs. The generic fix is in:
https://lore.kernel.org/r/20261216200927.3603489-1-angelo.compagnucci@gmail.com

With the FIFO size known at probe, 8250_dw also sets up DMA for these
UARTs, as their nodes have the dmas property.

Measured and tested on a T113-S3 board only.

Patches 1 and 2 are for the tty tree, patch 3 for the sunxi tree.
Patch 3 needs the binding of patch 1, or dtbs_check warns.

Angelo Compagnucci (3):
  dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1
  serial: 8250_dw: add Allwinner D1 CPR value
  riscv: dts: allwinner: d1s-t113: Add UART compatible

 .../bindings/serial/snps-dw-apb-uart.yaml       |  1 +
 .../boot/dts/allwinner/sunxi-d1s-t113.dtsi      | 12 ++++++------
 drivers/tty/serial/8250/8250_dw.c               | 17 +++++++++++++++++
 3 files changed, 24 insertions(+), 6 deletions(-)


base-commit: c9d71c8cb21b7b227b736b28cb318867e0474f79
-- 
2.53.0

