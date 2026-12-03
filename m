Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315117;
	b=hw6N11hWkpW/gwwaEEJNEXb9MnJ2za12V6jYfEc3CKIEXpHEbX6Q9To2FTZoL9vzUwT6
	 6Ch2Vt19Jfxw1BZvIY8t2fKToocaQwZN4MOcFuDm/K/ktHCXvUjrGsOX+cgE+U6eUqPgy
	 IG7V270t+VKRwzpho2A2v/VbyUyxQyXjnULGHD6TlU1wPRsTZ0hv5ygj+wmEwvMis7CYS
	 U9+n6cQVw8XGCVekwi0M2XbHmAxG6bZ+5819hgbP6DS9YCqYc5U3lUKNVaO7pir4lXx35
	 RxZhw52gc+VvA/DpAIJN9PyuFR7TVPNp0PR8BbpsKCZfjNVTt0ueDXD/wNNr4WH8k9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315117;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
	b=ulCinJGej8aB2eRN9o1Voxqqqe19nD6kP0+9o1RUIURgo2KrqI+9D/P7gCiGjI1atRQ1
	 3xEu1/zqYTeJpG5NKiROsT6xtTQ+R/skprySSeevx8KdcNOs3l9+464g7h77ltbXTI4Po
	 PzRoiqd7t8Cou6ADyjQEj36jl0plOLGV6hNxhw665bXB55LonIcgo3Yt3uAemRK090eGu
	 LAfHtqdtk4RJErE+qkGv0nTu3C/Rnz1cbwh49Y+I0EHb3yoxU+MGS1dpSDOOfHxYmaJ5P
	 +JOdQigwH3b1gbs31zz1EJAIBQ9RKMbLeDXuK4zByV98L8c6YnFaVZwCOcKPnydauoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgsQDYNW;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85552606A32C
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 16:25:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85552606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fgsQDYNW
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5eac01ff101so5482501e0c.2
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 08:25:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315116; x=1796919916; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
        b=fgsQDYNW7UJeON6Iz333SowDgNGJ4yxOhWUFwXT72SFJq3J74altcAjIT956QsjuLw
         sdsrlLZICLJZJ2I7LFfAYE9qD7H8vtV/Lhs6V/mZisRyGnQrUS/7mT9T5h0JkNO9ORTG
         j17gNvB/Ol67TQwHFjtT7ojVHFGmAiGC/FXvxJeKVBZPHYBCMq7nD+P37mj/Hrks1Hc7
         9xgxL9mi9/ALHXGg9+BQSevXYGFnS6BAJEIV2gxeT68UnovJyvOLdZFWMCtwJJStr0ZN
         WaNQAn+zDdQl8mb+wkXl2EGXsY+G1mUSRIYy8NU1CawwgXrjxsxWEWHsms9HIYqkSZMe
         Knug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315116; x=1796919916;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZUesBoVbpeQldSA4uYXlwHLuLUf230sPKJckk0WOtkI=;
        b=mqYvYbLdVZbfHXo1lU01j0Y4nvF2EnXxYwva/w97TyNKHBd6XZvifFsTqAW8Men2FI
         8t+dXmvM7pNeThw8Yw1E7lg/Ic5rWOJRJZupgUuGoFFp1AT3/DEnhn5Z1/D3uUau8ESX
         XaaHPtdRnLP2ddokB8fjrcuV94IkFUBsYDm8JapDIcURldq+P/+DG+jJTRfpb7WVKhNq
         7nnGw3qY0r80qzELKosoaUEEejf231hklhpG05dq/dYTlS8eqUxFuIBhQPjFV3pAeqSS
         RxwiwUNrSUJEvyQeA0n/EEW1HRsHPnPPMOPwjv3BEir4LbOpEzIhCmemQFnChszyghia
         X8kw==
X-Forwarded-Encrypted: i=1; AL+hErFDNglMOrMIrYzTPo97ZVY0UEiVeSeSaKlBvyRnpuVZ/RYesKuD7nB/Ml/JIpiL++0b3iK3TTSLVBAGnQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8CFjGCcmi6ksLKWG7NnHvKfGToTYjJCzuayVrW81iwK4NlcSqs
	t0SxGVKeMTbzBPzA4hCMyQEksTNkerlaOc7EwcG9qm6Mijy7Cn/LJUxk
X-Gm-Gg: AZFdTZesdZqu/qXfMwrlM+C6PkbM5KVWCk6f+vCEgeBrtxHe++OcrrqxPiPvbP1hVRm
	Z3Cm4W+a3STMNxAMo9LLVUNEhvwiZ+N0YZVE8EFNr5bjB/BVavLHFvOOpJ7oolgFYLVL2FG1XSm
	3ARQwYMRWdZ4rJiNvAur5tjfQsTWf2P9/gVvoWmUQekCjnke8E1ltQCW953vJNqfhqAn4yZum4c
	bJkWUNy2lml1Ex+yG/PNaOkF+3BHR2WRddlHASkPypUs4Czg9JmSqCnY6hMPNs1804sdSMwLpB1
	7yh1B4gR/Au+n9GM9NxG0a6X0bWWXUPibKo+kXWMmB+ogjW793QOseF6ml4W7uov/Wpsfpz4UPF
	TYaJ1SCId00A8LVfhZlZqX2FdcCe5InFPuoucRbAU13E8uF3X4vVp2DP0PYW5A2A9Kpg2fKz63u
	deNZFKyXS74GtAPfcn4w6KIfbsjVsR0dqvWrlV/uzR0nOv024QmWtIcN/7pCg6S8rBmIirjOhkS
	wyseeyAwtUZqU5chRCZDrqt06NUGmS4bfcRT6v4Isd6MdEFjk78tdBNa8v6RmvqSdsmPj9+WIDI
	zGElhs4qEs5nHxVEs56pMLGDilHJ4kK2Ek5cS+won+DwzecPqZPpjHMG8gfm+ihrloWzGKfgOVq
	Szccb
X-Received: by 2002:a05:6122:4686:b0:5da:9b81:1aa4 with SMTP id 71dfb90a1353d-5ee8ae8f5d3mr26736936e0c.5.1796315116559;
        Thu, 03 Dec 2026 08:25:16 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b4335e1sm43471540e0c.1.2026.12.03.08.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:16 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Date: Thu,  3 Dec 2026 11:25:13 -0500
Message-ID: <20261203-a733-dt-v6-10-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v64Z4ScPVdZD-tpQLUaPHDXo0yYSAmQ76eeb9gfQ2B-1Jw@mail.gmail.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-3@gmail.com> <CAGb2v64Z4ScPVdZD-tpQLUaPHDXo0yYSAmQ76eeb9gfQ2B-1Jw@mail.gmail.com>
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

> > +                     reg_swout2: swout2 {
> > +                             /* VCC-IO to the console and microSD. */
> > +                             regulator-name = "vcc-io-card";
> > +                             regulator-always-on;
>
> Shouldn't the pin supplies handle the dependency though?

They do. The PB, PF and PH bank supplies and vmmc point at SWOUT2,
and sunxi_pmx_request() enables the bank supply. v7 drops
regulator-always-on from SWOUT2 on all three boards, and applies your
other comments.

Enzo
