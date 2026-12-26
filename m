Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312163;
	b=2dwAH98G8Anw//1kYfBRUkDXt3yuCb8JLFtFhuYAaHEv1HYONC8wWFX4s01E0BmluO6G
	 0YLAfaoSmMS/XvfgxmsiaOGpG42QVxrDXOkowwveI/rP2PPD4Txirx7j7eh7Fz5bzqzU+
	 LpRPNIi0ynYquNc7kG7K9vrrtRAk6JAO87ol9CeKdnL6Pf2BoTAN7qiN4H3I79YHpaQyE
	 m59ikLtb3Smht/Td7/8f67RiNnSIHqxSnNtDWL+jKckZYUkYpcYjVQBzXVQBzA9iN+e8G
	 MIYak4n5PNylq4ueJArgMOiSm1P/X1QxL9469VHVsYWfIFN1rB54vOAhlonzt3/pvRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=YinoW9Rzqj1/C6+5Je4ZwYZpeQiQ6ayBgo6QNkPo9AM=;
	b=0AaoNFHbU9cR3qEXAW3TYzkOcHQaMDCC/DREdIBNFhuvpxAf1iki/FJ/gz12X8qIVeDw
	 uwTvp51E3pP1P+z3Lk4M1t7QimNcTD6896zEgVE2DHcXj8X2MRXJ25r4RUZDsmiPz/sCF
	 1Nb4JM55y36YjgEjPkfaXEAymA9Dw9ZIFA/gaMehVBVv0FhmXqm3J7GF71YX7wJ+dYXMh
	 0zqU8hwWwL2BfwtsCPN9InRP4IPoTVXM86fH0Iv/ftxO0uVemuf9GKDTXmRG3VLMCjt+B
	 92H1YYnhvkBaaN5SuqYEc5qaLnaRVBfk/edDmbd8SrgHAsyu/ZfUfEHhWsHChiMDavQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN+pwRev;
	arc=none smtp.remote-ip=209.85.210.49
Received: from mail-ot1-f49.google.com (mail-ot1-f49.google.com [209.85.210.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03AE9606A31A
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 19:09:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03AE9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QN+pwRev
Received: by mail-ot1-f49.google.com with SMTP id 46e09a7af769-86653b3fa1aso1543581a34.2
        for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 11:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312162; x=1798916962; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YinoW9Rzqj1/C6+5Je4ZwYZpeQiQ6ayBgo6QNkPo9AM=;
        b=QN+pwRevVXO7vrAK5uksWIFCk0weETGAUn//ZqO0mUoRFuJMxDeSqIWM8OdBu4p/EG
         0H2EcJ95h/tkkQovDnypid3Yz7N7arKdb7nusphBNLDWYsMV8x7vHbe29jRusWkfMYiw
         opkX8Oad/MRY1QEq74pZFcy440U6tA+jpdrxXyJGsKS/RTGdJqKZD8vFfQDp8uhEtoHd
         VE9Rr7UOoe48rmYlQq6dgsp2w/Cb1v66ARXfcvxy7VxoNby/uCUYwTV++/6E9FOTrd+E
         l3lFGm3DEnHKb09hCZJtHszmau3YEWJ0kBHcQb6Hb4g+kM0Xazc4w19Hkg72LLbZaAab
         /Bvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312162; x=1798916962;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YinoW9Rzqj1/C6+5Je4ZwYZpeQiQ6ayBgo6QNkPo9AM=;
        b=JGpCZd1gP80KWkMdD3KwQBk4YZLQP9owZwSVdgLm4dSzP2fTb+W3uC5+HyWxcNSecu
         DgwMA++/OraQ+mWmlOwU3aJPkWwmpVRPoeJMTHfSOXQx5OTiej7q/HZX/jTO+eE/MU90
         Ly+zfbACvUEP9RZQNaH7JCcH4WcFrkhQdVpTeIkgh9Zbr3vz0I1mfgZuQnrjG7G66zbq
         BMvLD/kdxCuWNweA3ci07UaF02OYNl2sOzU6ihVtiwPOvyAlrn5qjwa9BqhjPxd5j5/5
         GNnZaQ6DTBeq6pTtYvd+XEjNYuspsdovNgyX8ztVDlhn84Kf6cyipN4aSmqsW1OANLN6
         HvAA==
X-Forwarded-Encrypted: i=1; AL+hErHNoIphkbchp9SZxOqtGlUwrSzf1xlb1BH0hbzKVOEZNWDIln3GGHt4eGmMa6i7ObFdp6NoD39Dqu8J0w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEXmLEGJqGlrgLbkXSQMLzxrqlZk4JO85FlTOFLogcht3crpezB
	G/Ip0evXvmua4bSuwFhWlPScB5t1d5EoqhiibaR7SlNRvkHpq/b6MDX+
X-Gm-Gg: AZFdTZfAHE2oSmV4wTlpCGD5LmqjA3KTf9L3i1N3SViN0GgyGaEErMdC0ipPDmM8wu4
	ty3M5Bp3aUVvkD9JebLN41PNXxE34oWO5/JInUJAsG1qWGuJZgSspDe+7u/Mlw6WI9aWckGsWZC
	0P4T0RjiFNLLnlOOK66c09RUeHRsflklgGm4mpCf0I+0MySrDQ4NgkzOS1zbS1AtJcGub1NV0HF
	Gy2yJmhT7gD0gTP4MrROAircWBd10l0/3lRbhv9ZqvNGtKAthCAhQVC4oGOO3Te9u3ffS47W1x9
	CdMZzXsn7B7juwjNIMH72hytNGKMpwDabkPlPR5i6p8XGfPVU6lEESc+LJsg/LQ0+7FyDigKh0B
	nkthdMT567ZBFhKG/AONTm8vzKBhbe6dfc6H0Bp0AVQ2DNnEnqNJaOASzNOUCQ6iqnHGHwClgqx
	kPQvcT14CpsX5QIJ+qLOA18BGw5XJX27hx99zSaCWC1X8h3+LBkNLj6KwiMnDNiStjpoTBZM+24
	DDQMnxfuD2QiGfB9K8rEtrubq7MeK3YotyrVUoP5eku6RUrBg20zxMA1d+rKDXudT0EaEy6vw62
	SkWGdWD2D8OUCJBfh68O0GiMqOW57GobVl0RJTKY5pe+OhDE3Of6kIAiR63GJf9ZzE1NQrSDJxT
	Jre6o8kINJqbxA/L8pvP1P5sz1eL0kVk9L2oDM02GKSvx
X-Received: by 2002:a05:6830:2b07:b0:81e:abb6:749f with SMTP id 46e09a7af769-86683ff5fafmr12795393a34.8.1798312161814;
        Sat, 26 Dec 2026 11:09:21 -0800 (PST)
Received: from AMD.home.local (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm23587399a34.17.2026.12.26.11.09.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:09:21 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	"Alastair D'Silva" <alastair@d-silva.org>,
	Daniel Golle <daniel@makrotopia.org>,
	=?UTF-8?Q?Paulo_Jos=C3=A9_Rolim_Braga_Filho?= <paulojjj@gmail.com>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Sat, 26 Dec 2026 14:09:18 -0500
Message-ID: <20261226-1905Z-a733-pinctrl-rev-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com> <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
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

Hi Chen-Yu,

On Sat, Dec 26, 2026 at 12:34:30AM +0900, Chen-Yu Tsai wrote:
> > Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> > bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> > your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:

My Cubie A7S is Rev B. I read these today on the vendor 5.15 kernel:

  VER_REG            0x03000024  0x19038101
  GPIO_POW_MOD_SEL   0x02000040  0x01155550
  GPIO_POW_VAL       0x02000048  0x020bac80
  SGPIO_POW_MOD_SEL  0x07025340  0x000aaaaa
  SGPIO_POW_VAL      0x07025348  0x0000000a

  PC, PE, PK              00  1.8 V
  PD, PG, PH, PJ, VCC-IO  10  3.3 V
  PF                      11  1.8 V, SD card
  PI                      11  no supply in the A7S DT
  PL, PM                  10  3.3 V

I didn't check the card's mode today. In November it read at about
50 MB/s on this kernel, which is too fast for 3.3 V signalling.

I also have two other GPIO_POW_VAL readings from this board in November,
with the same SGPIO_POW_VAL:

  0x020fa8c0  vendor U-Boot prompt, same in 11 boots
              PF 10, PD and PJ 11
  0x020ba880  v7.4-rc1 based kernel, 0b01 in both MOD_SEL registers,
              card at 3.3 V
              PF, PD and PJ 10

PD and PJ are on SWOUT1, which was on in the v7.4-rc1 boot. I didn't
check it at the U-Boot prompt, but Vinicius saw the same two banks go to
11 when SWOUT1 was disabled.

> Good news is that my coding agent seems to have figured out a pattern in
> the values of GPIO_POW_VAL and SGPIO_POW_VAL that can be used to determine
> the revision. I'll send a new version next week.

The manual's tables for these two registers were updated in 0.93, after
your 0.92. In V1.00, sections 18.14.6.2 and 18.14.7.21 give 10 as 3.3 V
and 11 as 1.8 V for every bank except PC/PE/PK, with 00 and 01 invalid.
That matches the Rev B readings in this thread: outside PC/PE/PK, the
upper bit is set at either voltage, as PF shows here. It is clear in all
the Rev A readings posted so far.

I can boot the new version on this A7S with the SD card on PF. It has no
eMMC, so that won't cover PC.

Thanks,
Enzo
