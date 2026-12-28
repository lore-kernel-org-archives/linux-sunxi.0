Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498403;
	b=G1MGfykfBclL227nrXoj9IG7+FhGHetKP/nSAB/Heccdth+/sBzV9ErZpSceWv5CeJXu
	 yblKwE+qWhnhWk00IijHIEHhS2X+6Wg0TU3WN2g34MErEtIBMhYduQAFWwVscoGxbDtXa
	 cRktVJWwXgvyL5s5kwn93RFkeH6RALKeOdtUskWVAPppHcW8bvMB4owmMpHGzGQORjyTY
	 N2OI8iZABdxrC5NMIL5ykf4KfL+HLmCCAFHT39qULbWkKB+XEKXU21bMTODUyA05T51BS
	 I7kIu/p6XGUc3OkQWsxtdNrrsc21jArE1Drr7nadS3WKFm+cDXheZmW2v662srDxB+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
	b=rrCmowGqaGa/qsttDTpV0fJTK6vks3ECTNWcK/aPBcGGfY8wweryr7DbEiwEOYa7dQJX
	 Y+1RhHMDLeLVBnJugz/iVW8hpA8Q59/Yylo5qcOGLwoDLoJ1UP1/NWlDyAkygE8AZp31+
	 4pIMgiZIo9EexgBAarj1cRAtmtw3cgZoHzyL+RxOXSezRpfedS7uA+UW0hfygreRia7Gu
	 F+xc1xhEM66AhDDlHmQULVIWS1jLmvAq4sF3Loo87G1B2HWuasJ6xdwEnSDICLckP/a3/
	 lRemTh9+DLVt/dmaSLzE8pcD/WghYPouy8CxLmDMwwSdsbLAS82zPgfG0q5IoDsR7Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKxJNhT6;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB10D606A68D
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 22:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB10D606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKxJNhT6
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1dc305320baso752484c88.1
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 14:53:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798498402; x=1799103202; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=yKxJNhT6hgBH5nRf+IEDkMwZoUuWF5CNh8U8Hf/5YLCiuY4leS5PHK9diwLFtgoYPv
         mt+ZeAidS5AxJtBGaBeHoQ5BjZosqlOmhXx72zbBJ24/OQcdqIBU4JXy0MrP4rqash1R
         ppOW84rqbdXwt++OTz03oqBmRYM4qRTwi2hMDYJITKwl0zmBdpTZl9d9cjeeY31k3mCa
         0a7cwbMPvCvT+uNoqobnrmogMelkletW/GOZgLNr8osPBW4i4wyD/Rgb+XmnJt5+43lH
         s+ShHWLX7C8jzBooVUUlTD2PC5hm+QTKeBQ1Gt9sp8BDlSgJCmDYui/yxIKY7mJGcYOM
         uvSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798498402; x=1799103202;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=puCsvY6a+n/rBIwNZKHSGOB0BjHaNBARHhR2kQQUVKE=;
        b=u2B8NQhxPVsHNOkZwBqiC0xjSD8UAI6af5FtkkoOxYZqZ6B1esDuDi4Q6LRLnEyQ/e
         qA2w4o6pS3aliMa8zQJhCar50Td3xNdszM72E4JJ2S3kvuv6K+XGmqCUctpq1ortZa4y
         3kV53YWfL+VPC7IsKxkKjLel/9hAa9D4vuN9zOQ4OZwvVY4K8pT/E3CMgK2+9NxTKJvj
         PhnQS0DpsthAovpGjw6H7StVPjVdAu/MqfL5VjOrGxY6CpxNFBZLfCXs57NJ4535CLoG
         n5ZNC/uHRxN9IGk2z02qwG0hBLV4sci1Ldhu1zXh2vpRkW/TXy+ScIh03YhrPo/P6X7g
         jHKQ==
X-Forwarded-Encrypted: i=1; AL+hErGJO6sPRiH5S/03NFSpzsb6uHidw+u7lzOx4HXAPCMH71xv5PcBbBCf4MK3qMr3R8oplCwFrTr6deVYuw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGskiW+rGbvs0X+ggy/GqFc7Mlf/v+7eWdj1I4jvJSatWxKmo9c
	eOOJHdk+WSA5BlUlckfFb/sooj2Eka70+K/rSBwpcvEeskttQjLqcDpn
X-Gm-Gg: AZFdTZfnjdK4oXjkTPh5ySmO1wGW0SmqJsdsW5Ymc5QuubhuXcOtIxEcMglSf2KyGbp
	tWG0nQG+CE/1sULBYn/nQkMJxRzN7hHfD79+oM/WSIJADg+JXGlBZ0YS9E346kstem/MYEsNb4o
	uOqhWN3usX3Cx1OFcuHu6VzCDdsToX/ZjiBn4StaTYHOwwFvld5YuxGmo+AUbpH0Dqzbwvbu38t
	f7efAMPOZiD9N0XIUyCbrC4detMBrmxW8kpHGaHS/hgWC3XbMkuQYFa7ZVnsZKM+PBgo6cukQUb
	s//5jq5MmRDbzI21LT+nXMeGkukDDTvO8eNfWxRDC3UEoJz+f9rKjl30+X8PGNjdiSM62F+ZrRm
	9eu3r42YHSgEDK7+s4PNwIw0EgMzEFHZ8WzUzmYdzQKalCJASBsYJYMqofd98UsstKkh8uRntW2
	NENIzxapPOs78TKOdoPmMzxkEK6ptXo/HUpb2bGvVAPhClAYo67Vlglqeho9FE428udFPNetHRO
	a0HEYvmyF5Xw2yulTwLACXMVNdxTn/chlsXfF2dAyIWiG9/MzNg30PsRGN7DFSN5g/cTlHqJ6EQ
	73cyDfJWIByXduF3FDvtSHTcCBfe7+mOA00EMPdeeGyf0gMX6VzOY90QSOB1JGe3RtMj4vDaE6s
	ieugI2K0GKzUe1w+HhnwUryqEJFPtWvuqtrrjiH7f2ulyK7IucDSVOsd6yEgYjc3XPg+Er7S0gQ
	RN
X-Received: by 2002:a05:701a:8155:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1c9b6b6c45cmr20033720c88.12.1798498401709;
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
Received: from localhost.localdomain ([177.37.182.76])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm85607251c88.7.2026.12.28.14.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 14:53:21 -0800 (PST)
From: =?UTF-8?q?Paulo=20Jos=C3=A9=20Rolim=20Braga=20Filho?= <paulojjj@gmail.com>
To: Brian Masney <bmasney@redhat.com>,
	Ulf Hansson <ulfh@kernel.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Georgi Djakov <djakov@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Artur =?utf-8?q?=C5=9Awigo=C5=84?= <a.swigon@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Maxime Ripard <mripard@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	Alexandre Mergnat <amergnat@baylibre.com>,
	Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Xuyang Dong <dongxuyang@eswincomputing.com>,
	linux-sunxi@lists.linux.dev
Subject: Re: [PATCH v4 1/9] clk: implement sync_state support
Date: Mon, 28 Dec 2026 19:53:08 -0300
Message-ID: <20261228225308.14967-1-paulojjj@gmail.com>
X-Mailer: git-send-email 2.54.1
In-Reply-To: <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-1-5990a685ecc6@redhat.com>
Content-Type: text/plain; charset="utf-8"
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

Hi Brian,

On Sun, 06 Dec 2026 20:49:34 -0500, Brian Masney wrote:
> - The sync_state callback will be invoked for each clk provider once all
>   consumers have probed.

Thank you for this series. It fixes a boot hang that I can force on my
Radxa Cubie A7Z (Allwinner A733, sunxi-ng clock driver).

earlycon does not hold the clock of its UART. If the UART driver has not
probed when the unused clocks are disabled, that clock goes off while
earlycon is still printing, and the board hangs. To force this, I kept
8250_dw from probing with initcall_blacklist=dw8250_platform_driver_init
and booted with "earlycon keep_bootcon":

  without the series:                      hangs (1 boot)
  without the series, clk_ignore_unused:   boots (1 boot)
  with the series:                         boots (3 boots)

With the series, the clocks of the main clock controller are kept, as
the log shows:

  sun60i-a733-ccu 2002000.clock-controller: sync_state() pending due to 2500000.serial

In a normal boot, one clk_summary capture of each kernel shows the same
hardware state with and without the series, so I saw no unused clock
left on by it. The only differences are mmc0, bus-mmc0 and their parent
ahb-store, which go on and off at run time with the SD card.

The kernel is v7.4 plus Allwinner patches from the lists (the A733 clock
driver among them, now in mainline) and local ones, one of which adds
the CPU PLL clocks to the clock code. Both kernels have the same patches
and configuration, apart from this series. CONFIG_INTERCONNECT is off,
and I did not check the power domain part beyond booting.

The whole series was applied, but this tag is only for the clock path:
patch 1 here, and also patches 4 and 5 if you want to add it there.

Tested-by: Paulo José Rolim Braga Filho <paulojjj@gmail.com> # Radxa Cubie A7Z

Best regards,
Paulo
