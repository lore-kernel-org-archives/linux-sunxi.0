Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987359;
	b=RSpeXamnp2yJD0+JCo3llEEt9FK61gDaxfPofYWjpAJEwd1TD478GIqVpM74bR8bmtOv
	 kScuw2jugqPG1c9ZptSqXKYbfXUEeSb/5kij38d177xOak5gxweKe4M0ZsmFtyJVGe6oS
	 95EOH9q0XKREh3L0wAlOwChRoJvz2rak+6qbXAsYtqfQwuPKsfxTKRCVw2cKXgomAodZG
	 nKHtmoJ9+t18eP0Yr3S6twuCi9IxYz20Pzb69o3riFrLfJFduPcBEZvojO8uanOaCbpFX
	 Sm3iVpYld16PAiR8bCf3unt8SE4dRM9toMVn0BBiKkSF9kj2rZnsrGOQxDxgipYdjUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
	b=mjSrXSRjhFSrgwq8J1w0nLQpO5cXxdqw061TEi07JRPpAz7CIaTDBn7qCxy7DjYPYrCk
	 yF7tf7HKzwEshVA2RlfF3qL7UVELpwQ32wyYa+2tzrSBeByMffiv6gBvMIlKkvqWx/dc0
	 TgbasrQsuvJUqJPJG3JI/jhe8Q6TaVmGdGkFkmXSBobgq8JlaPnj3WU9k1a0ljjic2ySU
	 8R49ChD3umnje3ZUkYm96KKvlPquTb3pstXm+DRlgo8aS89B1IbqtfiQ7UenRgBU18Fel
	 i1N7jaE5ZpUpf1tnJi+9HJKMrBxRINs9MIZuCLmiClqLrYFaCIVYdqu0a9rU6IlTXgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw7Haru1;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E2A606A325
	for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 11:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E2A606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw7Haru1
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so1121028eec.0
        for <linux-sunxi@lists.linux.dev>; Fri, 11 Dec 2026 03:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987358; x=1797592158; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=bw7Haru19xlG17eEsxrDUkRweoZ/1rE/pHF6+V9ng2Up5ODPtZHEtq4CIcTowN6UvQ
         JubOLfbreOX2uRQD5dVkaxD0fBUOOu2/T6xlU5PcA61g9dwAjVds9W40RpNQzQ39gpvy
         p0OXgMbWn9Cppxre704GzZ5vQCi8aaFC4RwhaGzRVJ4GAUu8mRRXuG0uUqZFOsjXMdJf
         NbXMqsYc+fYg4lJZVyMqCcBNr5JHRFe17P37QDK6inkmqcBaObgvvg8Bpls+P5/ChIdU
         qD/tFjU7C2wMLweWKbYzJv8GbzOrGU38s9CLtadRR4RC6qbOcF4b2cJN+yKgzKQ/KaK6
         FBLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987358; x=1797592158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=gErDeAN4MnZNm/ufZXZMiagxfDLFACB8AvNDmSIIW27Xp2Qb57yvKepCtIkC8cGF5P
         xO9cuvA5M5uwsN97aqpoHNiH/pmqUW836ZPebq1aQPyNXPopUkAl/Jo16eZj/QiXxN7H
         kMAws2lXyG1Aas6MTXoDfxPnBQJRT+hXjt9ASvqXinJxNnoIHoC3xuNjjLNS8WzdjubN
         1uQpoYlX3P0bWf3UHsLkcKs1xVXD1ErP4iD30N8yFuV/ofN1WSVGlg8ZRemL44YoygS4
         CQYYggIULAL0wEqy5BFYzA78Yjsf39E3L8SW9Epr/EUtPCIBU50yQ7SmmecM0U2wAEKr
         1aNg==
X-Forwarded-Encrypted: i=1; AL+hErEzRwafFnIlDHgsYanLczswQVbnwVPJ3wrVioWQ+m1AXgi8bLxpdbnODjiq8y0iggoC0yR1WR5vwqVIOA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEX1YEvb/60Iy/uiQjB8A9LrHhFIO5g/ODu3X7owvyzs8iz0nwi
	R7ieLErcE8cow0LnC/tSx+NfuTdvvSA39TjsUR7ihQ8Fnpg7jIYjHjBk
X-Gm-Gg: AZFdTZeYuCET6hF61uU++8ovTKdrBv+f4m1KlI1FqRpGOFAcDAwBFwgZg1j+Xq9Wa69
	Z3LUB3MhOOa8r9h8bfI4pP4KA+NlhFmMAgRWXYgDeg5ed6VGezS0nVyHVwKEknp6TgIKqPvX8Ok
	IRZNrhhRjcTACaebYW7T4IJlEwwYB+pEbv39wD9Q/SxqQNLWORDStFyhPV2eT1xUsdgUvHRpEbY
	H/oVwJR4Yc5mO+IDYj0SLTGUzcuGDh1SGx724yYgYRHfuC82XhtBNOi/Aa0x/O600bzyw0E8VAO
	GJpeame5jurnYxJyhvO4NEik2J1La7x3vpsAFSi7/T1itecF7Ga6Gn2ivfHlGcJJNV4ZGUg4FOJ
	NO0sKXVXVFAL0Tdn7RsI5irDEMG5E1SZ7oJQQV829KfbFSKp8XUgjxz4e5lseFy8H3c4J1jKgnp
	c0Zayw/NK4E4vOR7/aLJjhiHJRQp4i4IDSWLQ44Hyr2iajCGq3m/Dt4uE4UpGWxNt8dnX6tnwI/
	ifgc3MVmoqN9iMryKmQMifIBdkyd6acHYFwL/08NoFDWuiaD8f0CVkMdJyYuVkII0460t2kGdSX
	/mvbY67Z0kNyQ5Gdn7GYJauJA9aEZ2oNZm9GQxzgznYx0m7erHBiGXhTEUhRU8q+Tc3wQoGjjpQ
	EHZidRDwHbnfXCA8LmXRWaioP2qvQQV07hj4rhLhAm7C93tQI
X-Received: by 2002:a05:7300:6ca8:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-389e36aeff1mr1924423eec.38.1796987358272;
        Fri, 11 Dec 2026 03:09:18 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:2ed2:6e68:e959:a3ff])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf8dsm4784494eec.4.2026.12.11.03.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:09:17 -0800 (PST)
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
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Fri, 11 Dec 2026 08:09:02 -0300
Message-ID: <20261211110903.39412-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org> <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com> <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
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

On Fri, Dec 11, 2026 at 09:17:38PM +1100, Alastair D'Silva wrote:
> Thanks, I have rebased v3 onto your v4 PHY series and kept the
> standalone "allwinner,sun60i-a733-usb-phy" compatible with the three
> clocks.

Thanks for the rebase, and sorry for the noise. I was testing
against Enzo's v3, which still used three interrupt cells.
Good to know v7 passes without warnings.

Thanks,
Vinicius
