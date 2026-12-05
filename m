Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796485239;
	b=cYO+kd/2kzxG2SGaPp2grTT8LVXT0I55dC4RF1PP11Gr/0RpqccP82YMPfN4aVfNtO3f
	 M4so8cGfjbVxullVBFsy23/sboev7kUTpwphpvt9zpQUCf1YaprBqiMHwUVZdzmOtndlA
	 cITpw52p5hGpEu1Y9JyrEVUQwB+z04amN7d38SRjfhfX7LH0EPyePiINoPVji6yz8Y29z
	 ffAwIiZa8TO/MHcbU76cEux9g9eQ+rrtuNV4QEw0yMy05AglXef3oItJjBF0uSFtKNrUz
	 5H5Dfv8rg2AsiOUclL0y4wA/Z3OkqAVr1hqXW+Zjw5ovqNSCOClMBqOd1UV+rI3N0zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485239;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=B3KIc32cplVEhMGPZHVyBVJ+CAs1F9y/f4M0t2mXyIw=;
	b=JsUncMgSJsdhQI7RD4mnV1cHd0v4HFWQnBdhsiHs6yxgtGkPJdraHGoDHZ4kmssShGXW
	 PgnmdnYIuzdzt3U7r/mXeHXw8QS8A7I1ClQnIYZ8LuotUoKgY54pjCkJ/lJkMdQeBwv1g
	 rR8fVyTm2yfK4two1dhGgaQuk5cpL3yGwijaIoDW6bG6ktkhIrnaZZidxkYVY8pKmoCGc
	 aOhtKc8yxmZHBVlNS5mU5Fz5VEJKpumw4ZMReER6lpXI72jDt6Nu606V7vbMEWf1hJPgB
	 6wlYDtpgMQU1CbALzteffZOizKVtZDbtbpCzJ/W8Iv5YVA9B1vp3lQrILyG0YPDS26A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Kx+nokcO;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E5CF606A322
	for <linux-sunxi@lists.linux.dev>; Sat,  5 Dec 2026 15:40:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E5CF606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Kx+nokcO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id; bh=B3KIc32cplVEhMG
	PZHVyBVJ+CAs1F9y/f4M0t2mXyIw=; b=Kx+nokcOkPLF0hIklY6YiA554/91FPb
	WN8D7mTIl4864G2Ul+Fkq3pwHaGuxJMOdzF3lc7giS8yS8+DHi8qMv72Ap2hSxQd
	t8IP/1MfqBSqfGhcYO7fKXe3BlkCsB+rjWQ4tckjw6z9gQpCvw3pvjHT/1LJ7Sbh
	eQc6OX1zT0cc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wB3ZzlXMBRrYH4nMw--.1996S2;
	Sat, 05 Dec 2026 23:40:07 +0800 (CST)
From: Zunyi Hu <roberhu001@163.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] Add AiLian MR-DHV3 board (Allwinner V3s) with SPI NAND
Date: Sat,  5 Dec 2026 23:40:00 +0800
Message-Id: <20261205154002.13537-1-roberhu001@163.com>
X-Mailer: git-send-email 2.17.1
X-CM-TRANSID:_____wB3ZzlXMBRrYH4nMw--.1996S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU7EfODUUUU
X-CM-SenderInfo: purev2tkxqiii6rwjhhfrp/xtbC6BcBnGsUMFffAQAA3k
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Add DT support for the AiLian MR-DHV3 V1.0 (Allwinner V3s) board with onboard W25N01G SPI NAND

Changes in v2: 
- Include board hardware details in the commit messages
  (PCB silkscreen, SoC, SPI NAND, UART0) as requested by Chen-Yu.

Patch 1 adds the ailian vendor prefix and board compatible binding. 
Patch 2 adds the board device tree.

Tested on MR-DHV3 hardware.



