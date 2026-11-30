Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043463;
	b=XVaruhvE5oAnm5Ca8nFJfWRI9AGEIq4Yu+k2lDnNGFicnFzqmM3TN7aNAhoGtjRsQMmq
	 7OhppyPS0vlgKwQq593rM1sTFP6GB41RfEH483XOply5fv0tnEcytM6k21YcPUiTspLR+
	 p7zX+SHyRa/hvFhdLOGOfYrTxvNyDp8DgRNkGkDJQ7B2rhcd10VgjYAKew4bu49tCzgGz
	 8sVsKSqj5dqWNMwwMBNbJvFyo8pAvLfyM31Aj+UkyFg8pZBiZ6qIs5bteyfOLQ/7uHyHa
	 nhWWZRmO1gEySa2T+R62/o7Q3M0MdRcOgH91hjyJQZBnJKH0vvsOXBkWJtWzEiw2l7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
	b=WUcyRErSJS6ATklfhg7S88o1Q3mOEWFnWfgbOu7ddgTDAnhPKYpSOG0cvHHjkNt1ZzBc
	 UcVmbcdHUClkN1jLI5m0hxQDUsmUe3+8fN1mGB1W4VDYHHs5BzuiT7ULktNGXlSIyTpAz
	 27E2j9g2yKXqEiSeW6mTF0sQuuxVq+/Z9PTF9uSelE6qSTV8q2zF1iMkSNCinPM/iFTLF
	 l4gxM9TcSSUoiju8pfMlhDPhpkrOWrupht26OaoWHtahynfGSdZy8pvgICo3j6bDTf/Pc
	 Z5zRsPQwqb7JoVx0N+dYsowE+Na99hOHkSfxnrRpbF+OCM+X0pngPRbe9j5608Rri3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=thegoodpenguin.co.uk;
	spf=pass smtp.mailfrom=thegoodpenguin.co.uk;
	dkim=pass header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JHxVPTwd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E12D6606A32E
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 12:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E12D6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=thegoodpenguin.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=thegoodpenguin-co-uk.20260707.gappssmtp.com header.i=@thegoodpenguin-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JHxVPTwd
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9215934a14cso85556636d6.0
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 04:57:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796043462; cv=none;
        d=google.com; s=arc-20260327;
        b=cd09p1wl96RGIfwWM/8k5O6RLMKZ/dTrziYyrUATsqsSAI9xamfZ8B/3kwoXAfaAhG
         TcOA1wRJvfK9qL9YzGAZiinVkidDyO3u3Ys35KhYGMIVrc1SYbF14lJ/3ykjNm+A7Jqp
         yWfwIPTwDThJzmqnwjxJcYrulvzH6ZCxPyJjWAe/WDlqxwR/5a+3z9AUrse6L1g+/xH2
         F6GIOOUmSjvi2xbjfoKsxqzNfV301NaSBUyERh2abJccUZQYVgxBGy6ncdKDRa8F0R5Z
         C3zN1d2lKYASh3zV5ru8aRPhZI0vPUI261sClpv3B5D05PJGaloJKO4O/KLXch55s9jT
         NOPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        fh=xkaD8T0IhleB1BxdVUL6Mox+YlROcSdVZ7i7D5GWvVI=;
        b=nyU5OrvmdRbqoslUnLVQx1iMleMbhozEG6Nu96s0rAQtTMa5HZUf+HFXZJo2fbOvZy
         Ep6S/o3gzx6BS6pslNoTlxnWClKt53a78UFGXShTCHHQxDpFglcsVQOKJ3zb54Pu8RZJ
         YABWUvdk7AHzWxOPvuxNXySSLY55e8erEq46HZ9zJB8gcFckXBZYPOLM+RCRZibDGjHe
         CWb2eGnR1rGfHYlKicQO2PL55G2zbJIHH15DdULlNGWc8v1g27LNQ0S4HITdizXK/LvH
         UsLTuQKli78Qa3hw1AoZGB8UHXyirT24vNsI7K6GXWrPX2ruFD/gEiszbYQYkWhZ6KgH
         /wcw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=thegoodpenguin-co-uk.20260707.gappssmtp.com; s=20260707; t=1796043462; x=1796648262; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=JHxVPTwdz+7VtBTxG6EJFn/X04IUxXvdOqAP4ymsgPdNxLpdlduGfdOElrjHrWTBo5
         kgYE84cyCAHxp+cU1OjnzTM5v0FkBa5zdi4h3ZoGlRG8uUxV+oCokt3u4m700wlihYyt
         KjhVQR4IEUU65Gv5x22vZQGLZpfcV/LLXUsBhnIvyPWWF3L4XszY5hnsaiXThPE9Cyds
         5nFsiGJWyZv+3UrLD+b4PVDoZo7ik/JOFN7XCK8VjB7eaqdsRaICbVyHWb8xvFY/M/xE
         lpKZQFMxN+PkRUyO5NBQ4BTvgRTfmWDB4RYWStfBo+vvS8c9f1kgL8WylkkU3zIapBwp
         dpUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796043462; x=1796648262;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=YJg9F6H2ay73Udff2CQwnSh3MRlBU9xqcOvKh4zq5eY=;
        b=Z8etxINRhEHTK9cOkn3jCVLnYBG4Tf2SuaSee0UaGZ1brsAFrYn2NfQcrQht5buW4F
         O4vi2QyPfDPFAiqdOCEjla+UlQ6H3O3F24Wq6jAE/zm3tGTCb08bC1U+upXouq2ftbna
         PgN+WnZcgCYb5E9S7zV9PFbyo5sKFWTyIr6sMJ2dcgj8m/kJ9h/ucBUPihH4DWmShN8G
         xa+tGukyMhhxZcTD9UbUOkRCFsoIHOj3vyEQGhRrHF802ncRdSJckOboQ1kieDjbxSiI
         OPXClBKlCYzZeOF6Go+3nWhtqWpv3xPbIOfuSXKsgHq9cf+RHb6Nq3/L4yWVul0OOOnL
         yVwg==
X-Forwarded-Encrypted: i=1; AL+hErH2SgO765cMtSVlrIuY3BUspbDQmJAFyMaGxOa5J/b4dbUguyHvX9LSOi1rMJspzK6MW2aNKTm+wQ0eMA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/UULQlC6h/+Q1D7tFY+vv5zqPQQcu6nOiFcpgtOjun70dF7u1n
	SXu3ts2DKPhU961RAjinh70iHR6MWA6oSsn9sw4aWyN4RoBwoHSlrThYt44l6B0GgbQr9SEWmRw
	n60xFFNmL11CJMOSxidYapRssyWhY6fC3I0NH3Zq8uw==
X-Gm-Gg: AZFdTZc5RvW8vDVSwVcjlWeqnWyTupWZnnsvBGDZYos5UHka3U12r7nfJKxKkxIbYTP
	ewVx+UQsvRoD3SKibVlQKFEwkOh0GvPDK4dqY4xAkcaLQjOZ9cLYyfgSSlB/cqow7FEA6WA565z
	mVlKLD0EOHLW9mLuVU8s6dLU+w1L9pq4LTnwsii80WIKuPSqlATUI3fsoKbT08ndJLmqv+5MvyZ
	xR7aNwmjv7L3bYT+fifWNvRPmm4rgtA7JuA6W5AiohMj+99n4H3YzEOA/9aaZan7U4KaQYV0tZg
	IJflYyM5JXKyQVWpRHey8bV38qhvC42OYVBXOm+pBUKu2j30cPtEb6fXYWOk7vNqtT4n5PFqfYy
	G/p4laWv5ckgPTWUvvK4YAiCrRyIyaq6PVpJEKrXYjYd7w+I/qrit7ro6rx3KjjCOAHBia/Qmuu
	TTM26N504Vskrq/xZrz1v/FAqkKuUEiAU=
X-Received: by 2002:a05:6214:3a83:b0:921:30d0:14c1 with SMTP id
 6a1803df08f44-92134a5d8b5mr642493416d6.28.1796043461809; Mon, 30 Nov 2026
 04:57:41 -0800 (PST)
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261125-acpi-mtd-v1-0-42ad2f645bee@thegoodpenguin.co.uk>
 <20261125-acpi-mtd-v1-2-42ad2f645bee@thegoodpenguin.co.uk> <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
In-Reply-To: <DN8E7IDQ3FMA.C1F6Q88WCQJV@kernel.org>
From: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Date: Mon, 30 Nov 2026 12:57:30 +0000
X-Gm-Features: Aa3M54oukolaST3QxU3isSbw9kbduP0DGCi_etP6gp1oqynrtkV2EP5aXXJAc6M
Message-ID: <CAA6zWZL4eO4cyyi6M2eEyuqaae7EaOSiiw3RLv_rW4j-t5vJag@mail.gmail.com>
Subject: Re: [PATCH 02/10] mtd: spi-nor: Use named initializers for spi_device_id
To: Michael Walle <mwalle@kernel.org>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>, Richard Weinberger <richard@nod.at>, 
	Vignesh Raghavendra <vigneshr@ti.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Takahiro Kuwano <takahiro.kuwano@infineon.com>, Vladimir Zapolskiy <vz@mleia.com>, 
	Robert Jarzmik <robert.jarzmik@free.fr>, Alexander Usyskin <alexander.usyskin@intel.com>, 
	Joern Engel <joern@lazybastard.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, 
	Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Shrikanth Hegde <sshegde@linux.ibm.com>, Michal Simek <michal.simek@amd.com>, 
	Nicolas Ferre <nicolas.ferre@microchip.com>, 
	Alexandre Belloni <alexandre.belloni@bootlin.com>, Claudiu Beznea <claudiu.beznea@tuxon.dev>, 
	Brian Norris <computersforpeace@gmail.com>, Kamal Dasu <kamal.dasu@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	William Zhang <william.zhang@broadcom.com>, Anand Gore <anand.gore@broadcom.com>, 
	Kursad Oney <kursad.oney@broadcom.com>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>, 
	Ray Jui <rjui@broadcom.com>, Scott Branden <sbranden@broadcom.com>, Han Xu <han.xu@nxp.com>, 
	Paul Cercueil <paul@crapouillou.net>, Harvey Hunt <harveyhuntnexus@gmail.com>, 
	Keguang Zhang <keguang.zhang@gmail.com>, Piotr Wojtaszczyk <piotr.wojtaszczyk@timesys.com>, 
	Liang Yang <liang.yang@amlogic.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Frank Li <Frank.Li@nxp.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>, Pengutronix Kernel Team <kernel@pengutronix.de>, 
	Fabio Estevam <festevam@gmail.com>, Manivannan Sadhasivam <mani@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, Stefan Agner <stefan@agner.ch>, Lucas Stach <dev@lynxeye.de>, 
	Thierry Reding <thierry.reding@kernel.org>, Jonathan Hunter <jonathanh@nvidia.com>, 
	Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Linus Walleij <linusw@kernel.org>, 
	Kyungmin Park <kyungmin.park@samsung.com>, linux-mtd@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org, 
	imx@lists.linux.dev, linux-mips@vger.kernel.org, 
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, linux-arm-msm@vger.kernel.org, 
	linux-rockchip@lists.infradead.org, linux-stm32@st-md-mailman.stormreply.com, 
	linux-sunxi@lists.linux.dev, linux-tegra@vger.kernel.org, 
	=?UTF-8?Q?Uwe_Kleine=2DK=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Content-Type: text/plain; charset="UTF-8"

> Honestly, this is old legacy code and it's not expected that there
> will be any new entries. And I'm not sure this improves readability.
> Since they don't use the data pointers, this is not really needed
> for the conversion, correct?
Yes, that's correct. This patch is not crucial to complete the task
outlined in the cover letter; it's more for completeness to align with
other arrays and can be dropped. I do think it improved readability
but I do not really care if it goes in or not.
