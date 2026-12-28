Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.137
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798416127;
	b=QXYef6v+EyJZ6quDKo11EMAjww31laSn7WibkN8PagTrkLld7zHiuLzA7ruCHvOutlBt
	 5g24N6+D0Upo8L/dJfpo6LVejhjQ5GSB5wles1ozNBnEBth8G9iTWZ6K4PkzgR+r+obBg
	 9GVme7+7fnzmK9uX96l7AsYqYC8arkiBNqp6DxvcyaVgcmaGM1IL8SXXda2A4ZI6M7u5M
	 9dWILb5NIdLVrP+d1Qvi8kJ4uQJ2lCH1hzOk6wQIC9z55qw5el4AE58sm1RSvLKXrFZUV
	 AIG55ezO6MbK3fttvKrhzhUzbd/6NRNgwrXPLfRotXQ+/L9PFNtVV5HFM3VJ3EVk14g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798416127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
	b=pLVvsvE8We9/VfnG8PxqySGVmG6oD3yd0h0Cns2zqdUxZMQ7SKkOxbaBvXpkE9ctmVY/
	 69j8+Akfq2/33VkWQNA+OuMfcv/qUDkYWTbLMmR/88//uCJjL/HCfO1w/jcibIOtCghyb
	 4milyfLRx/J8zi1+FSHorf2TpL+gw5d880FZxOaZHuTJVTOAYulClEPUEk42MSd1i4F5e
	 PkU0tL5a0Z2A49fDKLF87CeFdBe7SHIKkwgV9DAnYU2ZFlF+rTjV5LtM/rm89ErGkx1Sg
	 tu0LiK0qc1fptRlRh7LF09A6FOImOn//UcH9FaBcLBJR3MCuAqcRfxNMU7MZgkRxMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH44O7bF;
	arc=none smtp.remote-ip=74.125.225.137
Received: from mail-wm2-f9.google.com (mail-wm2-f9.google.com [74.125.225.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17995606A32D
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 00:02:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17995606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jH44O7bF
Received: by mail-wm2-f9.google.com with SMTP id 5b1f17b1804b1-4bf2c07f124so7799525e9.0
        for <linux-sunxi@lists.linux.dev>; Sun, 27 Dec 2026 16:02:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798416124; x=1799020924; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
        b=jH44O7bFUOxmYuyJQXGMaHecYRyLF45ROx9vJCYZmHk9GicWivl2UG3VryBYs6iMGQ
         BxEJaGqCggbnaIYkJKePI0GXB4xN1IsFcIxPZKw6eYT0VtJGNiaiKuiLD9v72CUZSyzn
         PbMo+6/Yh9BiGCUBLeKH4NY4D21J/NWxWfgDlDRqroCry3ykzt8pwVRDjXxZiCv+Xa3F
         BFPdnr0HMfFDThFNEP5dhG/iP/NoeOrF1oS//jh4wFt3ALQy8NaFlFWixQjk4arYO8bd
         j+77i4iy8FhflhyHN8zBg2QoAzv4yeV8jo2tkv6Jkc8K188x2QXetvDUwdCiaRmc98US
         S1ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798416124; x=1799020924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q+dyBAKx58idL0BxPQp+qajWulMjYj2LUHAm6RXYDT4=;
        b=J19dkMUslEsd67mNPOqfuveknq1bILotvzf4ioqvOl5GTc7D93yb7jYVdtENsEK/C/
         OFwu3In4nZrxkRYzw/pGlWbu3xuORWlU9tPuShdw6SzWGLp9m4c2iv0cfKI7pVY6IyBb
         z7jsZfnMnKEgmQoUaIXrxTMd5wJe5vXLANPfcPni9hY1pO/eAktWx9SdiqHpmkz3aWXN
         pcrcIln2Q8pLsBKN3aFskeNL9DHZR8DJma5RLdHxSTRqiJlUJzrQ+A3MDw1IdeVab2d0
         DbO4ftfaMs0b8/h0N+r+OwOolUo2YcRmDrYYDuUzT85HIClgwNuIhMP3l3ORvBXrXX/W
         GyUA==
X-Forwarded-Encrypted: i=1; AL+hErE6Dyb+3KP4q8EDNv1HSEk4L8i0v7moeT5tKlhB9PNuaZ4heeeXCCaB1FfKlr6+MoywPHIYQc81yHqRHA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGNio9AoKZ4KWvh8kQNk8jcVb3Ator+GawlCxAz9aG98kQzRDr3
	f7W8QmsxfFTikwOM7SdzITDbHJEnlCkq+aY08s5uGvampzqbxr5LSr4C
X-Gm-Gg: AZFdTZd0mrHrfNa/nH7yl0J1+ZOW7JHPKe6Z8jku1Lhf4zIseZIvU77NCme1ZXLSVGA
	6L6wNU+ZVMRbTWD1hB9aBmcbGr9f2VGr/4bLL1Yp4344DfN3m4VVSdAYngeGJVM9623tqWzB4I9
	shTNUZ+8nXrERJ7BMJm6guadlRqGvR9x2KvzV3QZTZJAHTlT0zro+FEOcL51v7afRCyTh2OKH0o
	m+1bLyRAznFGGkDg9fROKJj6GMxil/R2/zY8IBAb/4IjdlVZ/AOQVR2hjDHzp6ZTLCUrVkgu1Mw
	U/EjzIdjslx18uciLI32UY8cudGXmlhx0lo+0J0Semow5hEGDOnYuAr4NBusXN3Lyk3DNWcIQO9
	kWmUbDechG5ny4euaMU0Zza0v5u2TGWxLIyMCXHefV0rr8NtLh1sUVZba8dFkHfOQ94R3G5JZpu
	Uy9UR+NIvDx+lERKM39RT+nIWJKw0Sw2tMAcbwFVqCRxLqQb5XsxQb8zuwi09HBd/Y6gc+OHR8a
	g6xkqJmhD/AXSFv1M0P0Gl5/XKJiUyorv3WQQbMkn+JjKbt3AbZWaQ708GAyCpN5S3KdbV85QeE
	4o1g+EYoMvjKv01VYINqRGfM/nXhMS1VB9MOb99d0LT/8UBxqVf5L/IGdEjQAYt4LRW9H1CaRt0
	QZ7umwwvfM5xfq0n1VOO78hURWOATo7V09g==
X-Received: by 2002:a05:600c:a00f:b0:4bd:c852:6e34 with SMTP id 5b1f17b1804b1-4bdcf8c1cf5mr303168655e9.17.1798416124147;
        Sun, 27 Dec 2026 16:02:04 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm56396817f8f.44.2026.12.27.16.02.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 16:02:03 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: alastair@d-silva.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	gregkh@linuxfoundation.org,
	stern@rowland.harvard.edu,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org
Cc: vinicius.eduardo.pedrosa@gmail.com,
	paulojjj@gmail.com,
	arnd@arndb.de,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/8] arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host
Date: Mon, 28 Dec 2026 02:01:47 +0200
Message-ID: <20261228000147.3435458-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220223254.3478569-6-alastair@d-silva.org>
References: <20261220223254.3478569-6-alastair@d-silva.org>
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

On Mon, 21 Dec 2026 09:32:51 +1100, Alastair D'Silva wrote:
> arm64: dts: allwinner: sun60i-a733-orangepi-4-pro: Enable USB 2.0 host

I tried this series on an Orange Pi 4 Pro (8 GB, Rev B) and USB 2.0 works.

Tested on next-20261218 with, in this order:

  - "arm64: dts: allwinner: Add Xunlong OrangePi 4 Pro support" v4
  - "phy: sun4i-usb: A733 USB PHY binding and OTG bus clock" v4
  - "Allwinner A733 AHB clock hierarchy and MSI-Lite MBUS power domains"
  - this series

The onboard hub (1a40:0101) comes up at 480 Mbit/s behind ehci1, and so
does a Kingston DataTraveler plugged into it. Six reads of the first
128 MiB, one every five seconds, gave 38.7 to 38.9 MB/s without errors.
The MSI-Lite domain at 4400000 was on while ehci1 was in use, and
nothing was left in devices_deferred.

What I did not test: ohci1 only probed, as I had no low or full speed
device connected. This was one warm boot, with the drivers built in and
regulator_ignore_unused on the command line, so it doesn't show whether
USB survives unused supplies being switched off. ehci0 and ohci0 are not
enabled on this board.

For patches 2 to 5:

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

I saw that v5 will go back to the generic compatibles and drop patches 2
and 3. I have not tried that, but I can test v5 on this board.

The test program and this mail were written with the help of Claude Code.

Alexander
