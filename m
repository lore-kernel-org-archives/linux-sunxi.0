Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037868;
	b=LeBLwZDhKgzyCrdHE5cDb4DmumTuvJL25WYl9txd7Qo6JFh88R5rAWU4lrh0hyQxT98+
	 yFE8JXnihipbwAYhOuF7xY4VRACcMf/nbMrGV+BmamaabI1XIMDB885PmUu9cp1M9/rye
	 aTqCLcQFN0Hb/jUhrzgfg/+RpNxQUovKMSGOeUPnLL1SlnDYWQH3et4Mp3UJJZ5VwHE98
	 cL7o7qLJ6RgzMI6hTBKf3Xm9ZAyHoEwznpVOwGIuUihGUsIHc6FVyi4xjPHOtIHrMEG8k
	 EsBsMQHPl//b376SLkDP6waqFMnIV2r1oa3sH8psadxb+ZfL1Q14bFNngjsYQ/bfB4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
	b=IbuzOz8eQR55UJp+4F/2W7i5P5rG5Wu52vBp3jqCedK9wlj3TeVCJ1NF2TR3l4VlXow8
	 /Qc1689TZy2xJYHUGZvS/Gak9nFY5ExfFPLqwUvi+oGtFQ84yhOmgkdaxNBJ0eUYd9dS0
	 Ugn8BbpsATRXHMxfy+kY7torh5fNwfGaOfmSQre7oh2Lpr1uw0elOzUqlIgRVjWQLnDkc
	 mhyHm+g2qomQjzANaBN1sdHq5f9csveBcqY/J8Cw3r9ulvsDnsRrwgSnn1mzglnh92uqg
	 qfPxtjVNOoDUaX9XyH67w3gWUz9wqpyJ3x6RQtao42jP0IoVTJP2lUfXpUzbjVH+Zsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="LW9Ix5/a";
	arc=none smtp.remote-ip=209.85.221.170
Received: from mail-vk1-f170.google.com (mail-vk1-f170.google.com [209.85.221.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C53F4606A325
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 11:24:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C53F4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LW9Ix5/a
Received: by mail-vk1-f170.google.com with SMTP id 71dfb90a1353d-5c9e7731b34so6572985e0c.2
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 03:24:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037867; x=1796642667; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=LW9Ix5/agwOMfLOwmcssjflNRyv7uryPLFFzrTRJ/815UbXI89FODz6lClbvmvsUHr
         mmpBX6dT2xatXeZv/MXyjPy3KJ3i7vUwF6aV3tEPCzyHPMVo+gUf1PIAVtv+GrRlD9bf
         z6JPRs5IygLsOFmMgwsHq+9UgExEy4F5LC+wP8xK6et44o04t/pTvBRukdJHur9btx6v
         XA1NDnugBQoEhV8q183+gc5/27eulbLtJeWHfJxfiEM858UVfKxMRkfVts0YZbTripMN
         E+KypHsbbP239EUlAUe7jpiGkAW1+Xg78RW78y7UBN5PBrpeHLjfLql+JRhQvA3aJtqv
         c0XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037867; x=1796642667;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fSvJ7KdxPr6nPTC/bIls//fMG3XO6M37mDpgYsdV2U4=;
        b=JLGF2jGB99yOThW7nJHezlU3nCu/keJxZig59Q5bVjmIxhOoFAdTmQgMesw7pZazOv
         bgmlOBc5hFpkpsZU+tsscCO32p7eK9p+9bUbqJqoL7+yKfHOJzWs7RizcWhZ1q8Zqu82
         MMF4/GLd/OKhAd1A0tVgnE453uJ81+Q4YpYeVDAS/dGX582KrKrvd1rZeWLUqcxd3+//
         NAc0xyaInWYKMNlN6Ax7o9wIK7DeZgJQ7NViVBDoKVDLn1+MfU1PvX/ZLFcTVtiHSVNZ
         INFbwmxFacaJhkNliZJvbdCbM3EATjVnh19pENeXGVhvicbE9iJjFfKqJxXuOQliZ4qf
         NqsA==
X-Forwarded-Encrypted: i=1; AL+hErE1dK+uk+Je0cF/90OkGsiTb/r4COgJ/N8tPDKCLrIQyuEG3c7+HODf2WepcUq6msRQmdPcmc12bPrAvg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8lwsVKPEAT9P4KURF4qol8kSZ92BBsYPK3GofS/JYMgf6fOKlf
	NOsg0jpd1AwRBSdFClC8U49ZUMOnoZEx1TCKWiaNbEsOsZgjrqmsj5rD
X-Gm-Gg: AZFdTZd8HhQp/k5R40WH1w+JKEy+eErlJAfdfaMaZLtDLsZbc833TKRF6oE7xP7DpjF
	26QV6JDiC3UD3H0B0kokFzgJOxHglK8OUS74UmUqc/xlmxwxbaOM4gTGr9OrmwUQZ9V9TabFKkn
	bch55S4Qrx1NOoAs7j9hlen9SOR4grx8Igd3fEtFUJBpP2VKqNlEGIHlOdDGwV/t/+Vn/AByipV
	W0SApFKZCu0Kez2+W8lMcfsizZo8euaLLNvS5R91ZVOrtuDDtzYxNFo7IGsud0kce39kIRB67eN
	6qa2H799liRDonZeuTWT0tvFaxV7MS8Fb7PYYZ8/0InYzvfdLwVriCXGYNGYLJT377cXaNlQktL
	IhtRC+iQZcZMt0tTBGRBnXDGbZY2j0+p8Jw5vdtejYP1rrwn03sRULmyrs0g4izW34IG9+ZcKuT
	iPQRV+O4JX179UMI0XfY57NfxGDrAOX8MwQM3Ag4PlrRyLaTK4ZfdeACvogjXheYTeSYgUjNFbV
	w0YIZkqZa4t1qulmLyu86Z+liyh9HLJmL6Vup9xBFkY1SenuEgHL8FzMDFQ+ntB0uT6g5RJUsrQ
	8Ku4Vgw9TUffsAk+Uvofc2sKsvT4IZQ46HhtXGS+Lwr7tV0U5M98Zx4UrEjnOsI848R+1B2GIGp
	A8RQI0QuxjWpdkD0CpgdbuOHuxfvzrbXbbks57w8TpMvRbEyAQcRiYiXtFSknrweg4QSXYA==
X-Received: by 2002:a05:6122:4d08:b0:5ea:a1ad:6376 with SMTP id 71dfb90a1353d-5ee8adf13e9mr21512136e0c.1.1796037866718;
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b6641d6sm32480880e0c.17.2026.11.30.03.24.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:24:26 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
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
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/9] dt-bindings: phy: allwinner,sun50i-a64-usb-phy: Add Allwinner A733
Date: Mon, 30 Nov 2026 08:24:08 -0300
Message-ID: <20261130112408.47846-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-2-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-2-alastair@d-silva.org>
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

Hi Alastair,

On Mon, 30 Nov 2026 12:16:15 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> The A733 USB PHY requires the OTG/PHY register bus clock (bus) in addition
> to the two PHY reference clocks.

My A733 PHY binding v2 [1] already adds this compatible with the D1
fallback, and Krzysztof acked it. Your patch adds the same compatible
without the fallback and requires a third clock.

On my Cubie A7Z, USB1 enumerated at high speed with no bus clock
specified in the PHY node. I haven't checked whether CLK_BUS_OTG was
left enabled by firmware, so this doesn't establish that the clock
is unnecessary.

Is there a manual reference or a test showing that the PHY needs
this clock explicitly? Could we keep the D1 fallback when combining
the binding changes, if it's still appropriate?

[1] https://lore.kernel.org/r/20261116105544.669029-2-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius
