Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.142.180.65
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798211156;
	b=S2WE9LD0LvDy56P+qxy7z9VEtxY8L4A9o1t++/klxayWk8NR2KWutJicyNCb6FlKAqv/
	 zT+G77HMPV/kYbiimjtshD30ByP9MwR8B7VCEmewPwIX9Lrj/lBuvwT5GaQLPfDM+/is8
	 nBQ/i4mPP7b1oh1W7tzIOhydGEtGsI8XnvimzGGfzeOT1iUuluAFiSTrcuNlzrOw67Ff+
	 SucJgO2ivo9mts675J0nOpjhACIldO4Dvq3D+R1EGogYaKejUGmnrBrFZtFnAme3ZkTCx
	 HkmN9Bh4XIT8WSFAnOO6+pmOn1wCEs13u6prQhb5754ZWRVrY3Z2f3EPqd5G50OVC8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798211156;
	h=DMARC-Filter:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9+uJJ9aQEfAEK5agYhYEW1SgalxaGyT1jK8bx3uZdOk=;
	b=RBSzvFLWeM+n01kMaL9iQ/Ll3Ib6wVy0uNpR/Z902JUvrkdsY6acsUelAHzawYADRhbP
	 5/tZJwKYH9aSLrgDiSmX/fGST/mQ03qRIpnLx2ZfEmHYqf4nN/WcR3zKDUuvYZa/+MLwQ
	 bd8fXYmCS1mSRBe/evXaQACqnKXZVAZ2LqJQgndF5ZnjcZFpSIcRy2xSJHNuhr7zyUSse
	 W7IthYzsdghZ+liJqwKeB7DYQtbOR0gW1HFRhGXyI4QHiT4Ay7MDvv4GfJ/IUQSbvcPE/
	 F8MYYrvybB334fLJWqpz6qLnlYS0pbi9r3hFcnsK6FdjtytGQgsWrZ8VBQv37rLM3aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=makrotopia.org;
	spf=pass smtp.mailfrom=makrotopia.org;
	arc=none smtp.remote-ip=185.142.180.65
Received: from pidgin.makrotopia.org (pidgin.makrotopia.org [185.142.180.65])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED1D606A31F
	for <linux-sunxi@lists.linux.dev>; Fri, 25 Dec 2026 15:05:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ED1D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=makrotopia.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=makrotopia.org
Received: from local
	by pidgin.makrotopia.org with esmtpsa (TLS1.3:TLS_AES_256_GCM_SHA384:256:X25519MLKEM768)
	 (Exim 4.100.1)
	(envelope-from <daniel@makrotopia.org>)
	id 1xh59Q-000000002z7-1P6L;
	Fri, 25 Dec 2026 15:05:42 +0000
Date: Fri, 25 Dec 2026 15:05:21 +0000
From: Daniel Golle <daniel@makrotopia.org>
To: wens@kernel.org
Cc: Enzo Adriano <enzo.adriano.code@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alastair D'Silva <alastair@d-silva.org>, linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on
 A733
Message-ID: <179821109342.3559438.2839600250701466742@makrotopia.org>
References: <20261221131357.2904549-1-wens@kernel.org>
 <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com>
 <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>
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
In-Reply-To: <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com>

Hi Chen-Yu,

On Fri, Dec 25, 2026 at 01:29:57AM +0800, Chen-Yu Tsai wrote:
> Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:

Orange Pi 4 Pro (schematic v1.3.2), your sequence, read on a running
Linux after the regulator core had disabled unused supplies:

  VER_REG (bit 15 set)  0x19038101 -> bits [2:0] = 1 (Rev B)
  GPIO_POW_MOD_SEL      0x056dfaa9 (as set by the kernel, see below)
  GPIO_POW_VAL          0x020ff880
  SGPIO_POW_MOD_SEL     0x0005555d
  SGPIO_POW_VAL         0x0000000e

GPIO_POW_VAL and SGPIO_POW_VAL per bank, with the supplies from the
schematic:

  PC, PE, PK      00  1.8 V (CLDO5, BLDO1)
  PD, PF, VCC-IO  10  3.3 V
  PG, PH, PJ      11  1.8 V (BLDO5, CLDO5, BLDO2)
  PI              11  1.8 or 3.3 V, fitting option not checked
  PL              10  3.3 V (ALDO1)
  PM              11  1.8 V (CLDO1)

So the low bit follows your Rev B description, 0 = 3.3 V and 1 = 1.8 V
outside C/E/K, and the high bit is set on every bank with a field
outside C/E/K.

PH is a 1.8 V bank on this board: RGMII to a YT8531C whose RGMII I/O
runs from the 1.8 V rail. Writing only PH's field at runtime, and with
a kernel that sets PH from its 1.8 V supply for 0b11:

  0b10  no frames in either direction, stmmac TX watchdog
  0b01  traffic passes
  0b11  traffic passes (35 MB copy, checksum match)

That fits the Rev B table: 01 auto, 10 3.3 V, 11 1.8 V. So 0xaaaaaaaa
breaks Ethernet here, while 0x55555555, or 11 taken from the bank
supply, works.

PC carries a 16 MiB SPI NOR at 50 MHz; there is no eMMC. Full-chip
reads passed with PC at 0b10 and at 0b11, and write, erase and
read-back passed at 0b10, so the NOR does not tell PC's modes apart
the way Norman's HS400ES does.

The values were read with the help of a coding agent; I reviewed them.

Daniel
