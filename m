Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795897128;
	b=lF6R94yWOm8V6d/FLLR2VcHgDtJCtLNQTMru+6ShaGgl53Jn2b2aocQdUAkVdfJrO0mk
	 dF2FGfYLLSJOd9Md6QKXDgjqU9ZPDQMOD3CPK6NMYxB23zvhbz+NjIyWk9Y5ZheSU0OAe
	 7COLIuVA9ll1LU5BixONTrpNb1K/laCT/09XPpKBiqBWaq2d8x23Q/WRpf4h6EChjUk/I
	 CJlEn3/AanDApQk9LXo9Cw8KuTjPABQLykynGrsUoD8Omx1+oD1EZplUM3Es1ph18WZY8
	 APUtZm7Zl9AXpU1Ki4DEDFGmuMGW8sv8X42CLDVZw7JR5b+ybGkIzkeeQC0VEqOjv5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795897128;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
	b=KyEoxyOiYkfn1caEXXhTcNQ+1WMjvY1Cj3rPezR/YkI1aFSo0+36xaVSULlYrvBV+pZO
	 oVXr5mx0BC1IKd8o+jzRLK81+AA48iQr+4VSwPYJpAJBciTflnglDP9QWM3bUFtHlrQfd
	 xsiTjyji7K7rb5xFffqqSi1wg3I4auHNRDV0xsfoLLAYqo48pvfNzJhtL4D6xB0tTOTE0
	 yb1JuL6w8za4kzPF+wK2tRBYpTTGg3l6rHZglwPW/h4A2Zq9QvynVf988NTFLWl57tn3q
	 aWetwoLv8PkI44dxva8ZZcNXIqm+OAKtE5DNpEFzE4zrZg2hMbF8tKj99GJy7feY4aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kd4pAnGW;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23CF1606A326
	for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 20:18:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23CF1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kd4pAnGW
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862df509d48so6842517a34.0
        for <linux-sunxi@lists.linux.dev>; Sat, 28 Nov 2026 12:18:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795897127; x=1796501927; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
        b=kd4pAnGWfLZpSFffvsUwlbGwhaHrvnxTDuIF/B5cjd4UZJFxFrtAP8mlDOfzZ0sYI7
         QRBGfraFhBYdmyW8L7LjnBg+HDV3xB1LFs2fJV80sPrrzUP0gVuoNeTUVq1AQ6nB7Zfn
         DdI5yLQrbb4ZOEvkqog7eh5ui8GvUfCk2hDK3cWUHVa3YU+fN3myV7iPM/JSwprqYrOY
         crf81RpZftMCwL5A7Fq25ZNPPjHi3h/DuNXpFTrVC0wFuft1eDtMBhzAoYnk1D8KIBL6
         V7p6LSX9Mpt8RPlKZNoHu55zp09PJ+iDBngcOhyDIBfl5kTslbRxz7nlhoVyHRkXZVps
         Qg9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795897127; x=1796501927;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2FRxwKdYKM+GMvf4nDruwmWg1g4puns7abrvZANrHqY=;
        b=h9Pm2AOvNtQnImn1RCIJX+PM4OQDL3yRkkfnG8ww/Y9HI7OYUzmIYdyuVE5/Va+Pm+
         YTqn/Wt92NgcFX8iBkfnZyN8IAneXF5i//ZUl6JSxVSP4IiyFD2qKQ9dr5LM84MyR8Xi
         h+JXLICrkct3rc1KtCryZ6sgzPCVY+EC5bWrRMC7MP4JYqw0AByoEaHNN1/KMam4Bh8B
         OZWBjSKOefO7qoicai6hiXDRVF117PfvKhUdtVsKBNz3DTJq5sGOFrXJsyn7Twopub2w
         HnSJsHYG11m658A8zPo50hkWSOz0QyC91QYlAqROMhPSc9B89IvKUEH5vJMX2lKTKlya
         Z6tg==
X-Forwarded-Encrypted: i=1; AL+hErHhX73RZ33k0KQjlmCwaDQIsXf/kWWzKhl742p4VYfEGc9zO7PmPsJC0JcNKy+F17dWjN6fNYsKNaM/OQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/84uXzGRKMib/FhfmiGu8DmmrVdmPR0p7rLIjYU3J8kgmTTN88
	xzHH13MAjnDNLWf3FP8lb9YnUU+c4AHIKtqJcjnf6B371iGNyRppb4pi
X-Gm-Gg: AZFdTZfPYNO84WOtFhTqh78dOmXOcGF6jfSgclyY66iBnhbNf40xoPkB98QfY791SEP
	7ISvbGDDh3dIsNFGJXtiwrxwRQCUohm3L59c5lt56eVGHgEUVB0vTa1sIYmRl//tqM1wyd5iUTG
	a3dyTbt/UU8qHPWxCqMsNjBatrTupYcCYWeMDW7hrUsMe8sd9/GBWiR4xiOr08Nk5V95lm4LVds
	bOd2NVBndZO7nOetdhpF7lfh/WP1xU+S4gyjgctQTkoSAsofXRg08+CB8DF9y4qOtBwnZ8oR+u4
	+kMVq3KfVV8pG56eaDZ4D/MS3rTXBJAXqwZez9+YZE0hvtfqnOXDXxjVMtvzSBfmIlzfVLusdnD
	MUIsz+pyFyR0+pu9jutw4KYER8eprpp8mj3H2NIN/Zw1TI6borMCY7rlIyPrBAYpeaC9F5+ZXi4
	zjMxen9Gj7oJf6XMXXFXEnWE476Ja91qwZHzmw0XnzMQAyFs3Qm95CxrSfl8WyiBdQPfkhWWE76
	mIgGFxtmx97yL5PZsQQkorfJnMTFjirRg/tEAF8a3nux3HgEXkBrFt0zN9kSqN5qBPuz70hVkFV
	JH41a8l9s13DVsUCQZGvq6afmbq3/veGA49zInANl0MO9fZ1GuAJWMnTMkA9NAqkQPgmDTDTV1B
	6i9G9aVPzEFf5Krho7Ty3z3jeXaM=
X-Received: by 2002:a05:6830:2587:b0:863:3a1a:91db with SMTP id 46e09a7af769-8633a1a9fffmr15373346a34.11.1795897127059;
        Sat, 28 Nov 2026 12:18:47 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-8-156.gobrightspeed.net. [9.244.8.156])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8631670c44dsm19465810a34.0.2026.11.28.12.18.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 12:18:46 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com
Cc: Norman Herms <dockseed@proton.me>,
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
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>
Subject: Re: [PATCH v6 3/5] arm64: dts: allwinner: add Radxa Cubie A7S board
Date: Sat, 28 Nov 2026 15:18:44 -0500
Message-ID: <20261128-a733-dt-v6-07-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <fcdd57ea-8f03-45ce-886e-f0efb6f23d3a@arm.com>
References: <20261126-a733-cubie-a7s-dt-v6-0@gmail.com> <20261126-a733-cubie-a7s-dt-v6-3@gmail.com> <0a7f4a31-81ac-44ee-8cd2-7b5526af7442@arm.com> <IUp5Ow8SUNdgtour7we7BN_rry0fuoBNw-ucfXERukfbwTWvoWo5QjYLXAzxftTjGnsuhCCnwvxZ5fBpL6pFPL62oTr2hZddgE6XmrQ76o0=@proton.me> <fcdd57ea-8f03-45ce-886e-f0efb6f23d3a@arm.com>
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

> Regardless I wouldn't want to leave it completely unbound, but
> instead provide some limits. I guess for VDD2L, potentially the same
> as VDD2H, it should be 0.87V - 1.12V, which seem to be limits Google
> turns up for those LPDDR5 specified values.

v7 gives the A7S ELDO1 (VDD2L) a range of 0.87 V - 1.12 V.

Per Norman [1], Radxa's boot0 sets DCDC7 (VDD2H) to 1.12 V, above the
1.10 V maximum v6 has for vcc-dram. v7 raises that maximum to 1.12 V.
With either loader neither rail is then moved after training: on our
chain DCDC7 is 1.08 V and ELDO1 reads 1.075 V, with Radxa's boot0
DCDC7 is 1.12 V and ELDO1 reads 1.10 V.

v7 also drops no-1-8-v from the A7S &mmc0, as you suggested on 5/5 [2].

> I will adjust the DT for the A7A.

The A7A board file travels in this series as 5/5. Should I make the
change there for v7, or would you rather send the updated file?

[1]
https://lore.kernel.org/r/AzjLG4iAqXVYU5xs3jzLGCHNElMjyalfu_xCbgGLeyvgkAXIXMDFHCm4LUyEe1sq6C4gcLhjyje0myr_eNKHhYEmWpoAVHJF0YHgGW7cDVA=@proton.me
[2]
https://lore.kernel.org/r/5cde8317-61c0-4405-915f-44fcc3c54389@arm.com

Enzo
