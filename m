Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036874;
	b=5tg+TBMIG6kgr9Fczy38lQ0X8/mIaYUaqNr0Jvzg5+lwVyByN3wlh6K8I4PC0RzqeS09
	 7uSjfuL6RPV0x+kXCc8QF7gOITzxlPQEGYDsrN1ZEdJ0NGX/Q6CusCPmSWL8H25WlyJ1N
	 jlYUC17j9sHhQw+0o0J8gaeq0CDR79XdDhTv7QpCFYek13X8kK8pvy3hLi7iPpMLmuilD
	 ksPnF5+7/N0kgvQwd6WI/9gP+PFLx4VVW9fSv7H8uQ3vYbUMQLYcVap5hWwE1WzfAWNqG
	 AdT5bhZEaMRCHBpGEifSuszReO8RJJwMZdug/xIH+ZVUkESMzK1VUxbt6ZrmuSQydxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
	b=EwVYHs1ZDCIkgAT/Ln3xF2djriZqG59acDDet+NebebcTBtwgHX9/JUef1WlggYbeGwy
	 DS5HfXesFB1UyhAOBwaSvGxn5PDhEGw/VKWQ1SCxOiktS5nkRkxHkbt1wARtGa4hK8gnr
	 9uuXlkfiRISS4w+4JfP2g2vdi52GmWwM5j3d+DKlWZj9BaXtE0taP6UnB98nspIQ86pCC
	 cxzKx9DugzEFscYFuHSXdXb3aPdmvSe57Oordaidg+3FUOi2vhe7QwW7RskUndBaFgXR3
	 Ns491Z5ife6l5QqyhgXhN+FMnXqBZ0vI8ZNjh43AyV2ZDKsAYOb9PL7xDPCq+cYHyUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QisFtvE5;
	arc=none smtp.remote-ip=209.85.222.53
Received: from mail-ua1-f53.google.com (mail-ua1-f53.google.com [209.85.222.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E556E606A325
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 11:07:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E556E606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QisFtvE5
Received: by mail-ua1-f53.google.com with SMTP id a1e0cc1a2514c-99071945aa7so5490712241.3
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 03:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036873; x=1796641673; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
        b=QisFtvE5uokya2b5MZ7Jdtnz64Dk4xIH1q7jSwBI4nSvBmt8yd2yEIixlMH+GQDjdO
         XAlqmmzmK6WTWhw0/Y4xxjJrUvcEpoLCePKZ/3a8sURKF1ZkXd2c7WGNEvRcSHocMZqP
         V0QMX0L5QIJFRb0K3mxK4inGxBG1LP6yXhsxdy8rbRN6lO+j8lOHSL7R6Bc/0CkusxSJ
         gQL89zZGB2EMAzCK1jdTnCBOcmPBck221/fRWqFsMP43kjingjh30SyrS5EeIhsg94/X
         +NFBoDN2nCULy/6aKi9t6e/vyASVfePFhhpDuaPj4tNHtNby7Gyw2MfP3kisRyOIY7Tk
         yCgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036873; x=1796641673;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2g5j0KWgShcm3+b3D8g63JOAMhRYdBudYmmvr1Gv9NU=;
        b=QRiOwZhPdxAce/LQS/XOlF6qD9YQYZLZsNx2pS1zqB2y5pDsJrRJazxcvPARQQeP1o
         0dG5c5kw08UELrEAtmPbx/DlR8+8FaXK66gZIaog2qyP8jmI/SnC9WCvxG1YYDvGDKhN
         BwbyJgqkbNCnQldiuUfdnKzet0HYb6zjQq2Pr6SF8pB3kWH2gFxR6g1b5nc2XV9YCdlM
         mAeeCsuyTvbJv2QHfY8WSRBIFSu5VA+7oZUCZX28eSxWjDjrOlXH7IEaRmBEuNpxhzOf
         64fuau6D3qiNqkVo35LsgckM96+jVvTV83Kyt560cI65vRwxo8gnQikvVEHIMQ1VzlTe
         TDdA==
X-Forwarded-Encrypted: i=1; AL+hErGFOhODsJ3xgsPPB1dLMaqWPR9LNvEwGhMPyTQLQ+uE0c0Aa87Yc09fkkpogEi6DAOsXXuGO/zpPXm8jg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+ixAIfkwmhC8DZDFM/00i0lLy/pgVK24pfylrwY5D2attPzcDb
	Xe7rM6Gr8Q8CcuYx7AqQLO5KrUOvaQc3vr6MU8OJ31RJHZQLJT7yHMcp
X-Gm-Gg: AZFdTZdfixZU8DRzDFopAis4nDB6eQLs6r03N/HPxEkWRr+MRloExJPHDINmxziB72C
	W7rmsmS9M9SvsmnShJEYIMLo2hI1QKgSoXx/OV+R1aBx1IFoJS/8ywkU8OxqWXjJtMXmGJF+GHJ
	yLEYs9pz//QoczQV32jgZBm5H5KPrQE2pj0p+SnRUWlO2UdSYa6v2CNhkpn7d1nQYW7lF3nxm87
	N1IlzaeFzjHKackrNobC8BvbpV3TpCo2VBFTQVT7naD+5MRocFIbEwjttwg4FWIycmT4GHI0uwH
	lg4Dj0f2HosMMn3YfB2qUQ5nqv+PnNN/1HT7XmD2jcvibJYxpRWl9XrDAZDwPJRogQAjngWgWAi
	hNv7ygsGQBt1oDxS4ao+NJnK1oNJPsLSgKaW8C2yWUPJJ45Dw7LsbMLke1j9vrJn2u0T9BYqjki
	sOyCc4WxuogAgA+Jtq+eEax0Ie0/BYVXCdki5Go8WN0Tm6Rdzfwbwa8e8Zkae6AWqzYaIDo/FB2
	RJcKqMWHpqrXYFHHfK9mBAKeW/p3OgpYCK5HRNtyq8mJL99hTRE8IqR3MMBIRzzDYLZSKgHj2U8
	aWZgZQxLwZBQQF++gVzNq013OeWgisxfQSG4I7W/v/mToriXJFWbTMGI7QS1JqMecUOZVoZNNkH
	M0R73ewkQHyy/yX0dMB0wAzesMBAS9l01UKLCqkQSDlj1hWj0WXNIeYVBnjSLfcHtAEniCA==
X-Received: by 2002:a05:6102:604b:b0:7a7:b6a:b022 with SMTP id ada2fe7eead31-7d7395adfc6mr17214431137.22.1796036872818;
        Mon, 30 Nov 2026 03:07:52 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7d6e7d784b3sm33583930137.2.2026.11.30.03.07.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:07:52 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: Andre Przywara <andre.przywara@arm.com>,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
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
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>
Subject: Re: [PATCH v6 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
Date: Mon, 30 Nov 2026 08:07:35 -0300
Message-ID: <20261130110735.44699-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261127-a733-dt-v6-03-reply@gmail.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-4@gmail.com> <sashiko-outbox-236169@kernel.org> <20261127-a733-dt-v6-03-reply@gmail.com>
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

Hi Enzo,

On Fri, 27 Nov 2026 13:07:20 -0500, Enzo Adriano <enzo.adriano.code@gmail.com> wrote:
> Vinicius, could you check VCC-PM on the A7Z schematic? &r_pio uses
> reg_aldo1 for vcc-pm-supply, while cldo1 is named "vcc-pm-lpddr". I
> will carry whichever fix you confirm in v7, with a note.

I checked sheet 7 of the A7Z v1.10, v1.11 and v2.00 schematics. The
connection is the same in all three. The SoC's VCC-PM pin connects to
VCC-PL (ALDO1, 3.3 V) through RA13 (0R). The alternative path to the
VCC-PM net goes through RA11, marked NC/0R. The Port M signals are
labelled PM3_3V3 through PM5_3V3.

So I'd keep vcc-pm-supply = <&reg_aldo1>. On my v1.11 board, I
measured continuity across RA13 and confirmed that RA11 isn't
populated. ALDO1 was also held enabled by the pinctrl vcc-pm consumer.

The "vcc-pm-lpddr" name for CLDO1 is confusing here. I'd rename it
to "vcc18-lpddr", as on the A7A, without changing the supply.

> Also, is no-1-8-v on &mmc0 fine with you?

The A7Z &mmc0 node in v6 4/5 doesn't have no-1-8-v, vqmmc-supply or
max-frequency. I'd leave it that way.

On my v1.11 board, with the v5 dtsi and my A7Z DTS candidate, MMC0
ran at 3.3 V and 50 MHz, with no 1.8 V switch attempt in dmesg.
I haven't booted the v6 DTB on the A7Z yet.

Thanks,
Vinicius
