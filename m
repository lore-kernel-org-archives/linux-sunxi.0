Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797252218;
	b=RwmvifGV2JZMeb4KN1WrlGYqHRFGSljaGy6Hx9iV3i0uE1tl64qEAbimPIwaqeI/e3ox
	 vqWjlmZtU+3BwbbUHWF1/2CJO4ZryN9Dz1YMHXEVfOwbH7l9DY6dk3q0qjrh/lcxedZjE
	 2Owwn2K9gAn/50IokNbnx+jBrKL6aopSWFFSfDTeH9kFbrkzb62l+nwCCnB0o7tmL4tJZ
	 ixFfei3XluGEnd89BaHlpjSosFG5NcdBDWCwRg279YwTfrGQNx3QEL0v47bxdDBO/1M8k
	 SXacKwEH1yypfkjcS1zqbHizc3pFb92K2BHomShgVEwT9USR+00nCvNNGKvwvM4MlDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797252218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
	b=4oauuodyvSMzQ0VRVVae4VFL80zLTNUVt0IZxb+ePJJl4FV84ESzz9H8nPl127pQzaKU
	 VHj5KC4wgnU71Gw1/vT+ZsKJ458c1oQz38uHz1pGQpop242uN7zJ1X3aWoa/qLHi/iPMh
	 4do8/bnBnFciEAX+N/mNGbXZatPZRrGDC+U5ZES2VeBQCVsKO92APnA88oynIDV7Rs+pZ
	 YDcgu6Qac2u2LXaIgJkrVwGhNkpon6EVDVlyx7R5Cdlq1QlvLsjsvXzyLCViU6hHjRCBM
	 Gqo98mgKdRU2dgRXLB8Cv1z+nTYjuv6k/md37njMb/1I/YE4+uV1bw7rkfIrlfExYbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLPhLiRa;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23550606A329
	for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 12:43:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23550606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLPhLiRa
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-5364042eecfso44401641cf.2
        for <linux-sunxi@lists.linux.dev>; Mon, 14 Dec 2026 04:43:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797252217; x=1797857017; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
        b=oLPhLiRaVbDyRKCPghWV1B015daSuZ82yglNyvpiIQR8o+TDkqksVA7QGpqac8GT8f
         EOMPwEswrNV18UDbs6XzzBu08swcmCa2t13uLyLgEburVeIbyZLSXag+ZxX0pznEH7Hh
         om5y4z4IYSVn0SdkhqVqQFv10/L2G84JeI4GtK+WcpZxacKRafqBjg7+oeX6O69lH7Zk
         Ijz+2IJqom1xPj1kMl6dDb3iT8qfGZ+xD3c+L1TNq8lbQ/8tEMVrsro72tHr/wnKOpeJ
         UNygw7mx4BAsCcQL0DC04vHMZ7tuHa7JIOmKmi58rrIxbMeevd2KbhafzoQzR6mL86v9
         qaNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797252217; x=1797857017;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WsA/PGXRvy6KVShQVFS9G5s932Ae5V2q201HkOXn/4g=;
        b=0LNvGSAuB5LSDC1VK5rD1hrlqqIUx6iV0HBXYsVsqF4XOvokN78ILuRCaRSOgdJAID
         Bs4n1yQDxxtKAkPPq+6a80Qf1fGIjo31JOFpF3Vf3Uew6tG6ehJRXI+OMAzcVfkE/jf9
         VLJKrMn5fg4r1bSnhw3NVIpuojMj0qIhGJ21Bp3TwrQXwoTke1GoP36cD79A94c05VQv
         mHVz4fnoEvhM44YzS2ZxwB/jPu30+kQQH7HjUR/+o6T01hEqJ6xEa4fym7O3RyDZnjM5
         gvUN9t6QX+JIbSxp9Aje9mMKuJMu61BwleO9bw3/ZtjTtPgjBoOdmZezTgHhcVzIRFs6
         p23g==
X-Forwarded-Encrypted: i=1; AL+hErGm5IcuQycPci2TaNc35Y40Sbg4HK0lDO1rm26yaWDniHizVFbT8bst5qzIs6GgGDvA4m+/l7LrzaM40g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/rd8tuweWL7O08ZltJluXW7cE8I8LxBtH3CPWPJqUyZU6aF/9X
	hfY4xbsUEX45SviUusxUNnIJTpGXhewG130tvhffkf4jWNe/ieCdozdD
X-Gm-Gg: AZFdTZeXPvOfU20eulqehVXTu4Qet88qFN3K0oV2fKRs15mHMv6YIaV0jpPVG+ixjKy
	aeVU055TVGCqTwUj0tSAN2TjwF6GUVyVvAmYD4tY8i5AAfJ3AtqI1W84F3YljbmHKvpRuRckAxt
	LcgLgzQ/p7XH1H2Od40E4Ke2toXNY1rlHviddvA7JPeIXAXSAuwL+STUEma4ZzXhsXDDQToH6dj
	U6E6a0xiXOZ4MLTvS6Rrp3SYEYeTn5cK3Y198VOh2uSyXpGbClxDdr5ahCBJgxJSf3AufICMDwx
	cfln1D7A98hHY4x6DKWQHnCsmPgeOEfHfunv1gPfmxHicuHA7f2+24GGONrBRe2WXQfiYnT1DGe
	Aa0SHMqNFtMaZ18jZL3NuzUNeTpOqNox/FdDcMbK4OmERk1MlLuy+zE/vJq+AC8Uik0Kzay/2y9
	yu+7wtqC3Uw/NPtvvkNIq68oCUGC6HCDxJ23Jtd6TmiOqkWF7oSOMeWOpXYlag9B3pxdj4XVBMy
	ASVPQmA3rSKApLee5rCKqiMHm/P/wk5cWTIm2NuPcu4Cs7DFAa6hMM5HgwpDqj2Tx2qrtNI7O/Q
	coT4I6DIh7B2Tohxai6YSWj5j/8OOtwwnZ3khlqugrZGTPUS1J8d2AI9uClnys8HIRyJ3Ahm1WE
	At6dlcw==
X-Received: by 2002:a05:622a:1646:b0:560:247e:af62 with SMTP id d75a77b69052e-560247eb3fbmr37350981cf.74.1797252216867;
        Mon, 14 Dec 2026 04:43:36 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e1857sm41579151cf.1.2026.12.14.04.43.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:43:36 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: alastair@d-silva.org
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 7/8] arm64: dts: allwinner: sun60i-a733-cubie-a7s: Enable USB 2.0 host
Date: Mon, 14 Dec 2026 07:43:34 -0500
Message-ID: <20261214-0315Z-a733-usb-v3-7-review@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213013127.3204917-8-alastair@d-silva.org>
References: <20261213013127.3204917-1-alastair@d-silva.org> <20261213013127.3204917-8-alastair@d-silva.org>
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

On Sun, 13 Dec 2026 12:31:26 +1100, Alastair D'Silva wrote:
> Add the USB1 VBUS regulator (PM5) and enable usbphy, ehci1, and ohci1 on
> the Radxa Cubie A7S.

On the Cubie A7S v1.10 schematic, U10 (SGM2576YN5G/TR, sheet 13)
switches VCC5V0_SYS to VCC5V0_USB20 for the J8 USB socket. Its
active-high EN has a 100 kOhm pull-down at R65.

USB_HOST_EN comes from PM5 (U1B ball N36, sheet 7), which matches
<&r_pio 1 5>. The existing vcc-pm-supply = <&reg_aldo1> matches RA13
tying ball 1P22 to the 3.3 V VCC-PL rail.

I built arm64 defconfig Image and DTBs with your posted v3 and its
prerequisites on next-20261209
(15908e5a31434d8e401f705a065ad534c8a6b22a). dt_binding_check passed
for both host schemas and the updated sun50i-a64 USB PHY schema.

I also ran W=2 CHECK_DTBS=y on Cubie A7A, A7S, A7Z and OrangePi 4
Pro. The pinctrl interrupt-count and UART compatible schema diagnostics
were present before USB v3. Patch 7/8 adds this DTC warning on A7S:

  Warning (property_name_chars_strict): /soc@0/phy@4100400:usb1_vbus-supply:
  Character '_' not recommended in property name

Patches 6/8 and 5/8 add the same warning on A7A and OrangePi 4 Pro.
The PHY binding and driver already use this spelling. A separate
schema-only run with IRQ-bank v5 2/3 [1] and UART binding v3 [2]
cleared the baseline schema diagnostics and left the three DTC warnings.

I did not boot or hardware-test this on Cubie A7S.
Nothing to change in 7/8 from the A7S side.

[1] https://lore.kernel.org/r/20261210152926.355111-3-pmazzini@gmail.com
[2] https://lore.kernel.org/r/20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com

Enzo
