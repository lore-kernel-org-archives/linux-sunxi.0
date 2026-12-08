Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796726583;
	b=tuAQ0z1ayTpV26E6WewpSw2YzyMG/X7hCelaUak3xkxaFMGxD+7Wj6i2219Zc758E6Ja
	 wcEwJivNou6TyTErHR0ioVRvEdW5N5RPQZxPlIm0yVbthWQiUUdz1sev4z/nrdVwqTynQ
	 94pIbvNkMyjQsAQx8WUQ4uMheFn3259xc1fj6CunqiDODwYHCQbigdUqYcL/Ve9mRCuXJ
	 JfP7KNYuVK6Qv0REjWbR122hEmr7p/yvCLx3BJg3KOF/5p9j5DxHRNwcKpuDmltEv/on7
	 lCrD9cb/+N4YKimtH+Yt/1mfsDNYqonDkDTnVFn7NE2nDH3lM7lybUGHPJcUl56ekhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796726583;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
	b=Zv3Up+OwS8fye1Blul/BTexZa/22snBtdLjMyRDqC4IZItTFrKqTgxdZdA2zaxz5aZO6
	 utnXahDct/PoGKODmuPAkj9n6Xv4TNgGSUONsuBh2vA7iCTLgX2vGDakLaS0lhKeAEiIW
	 Jlh55EQgviRMk32y4nWGejoobhkEpkHRQMeFtGn/7bCfeXvmnvEhE5f7sJ9hTWElmG7jb
	 hUpK1bRBczE5/kFcAp4LqspKAfeKpmJhrmBscyMZcR1hsh2aN5lPyYuBA0d1dNAGivxcH
	 ig4lO3g3tIIe1dK/IDDMd0jJHnZ+xjlhn6gfXKjGMSY/iFYW1+rKQHrH7Q4guUXqttA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CqFv6M1D;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35DE1606A32D
	for <linux-sunxi@lists.linux.dev>; Tue,  8 Dec 2026 10:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35DE1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CqFv6M1D
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-3874cf7625cso5556305eec.0
        for <linux-sunxi@lists.linux.dev>; Tue, 08 Dec 2026 02:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796726582; x=1797331382; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=CqFv6M1D51R2B6ZVADzZKbhMczdljafhiEwitvgQn8lx00VnvbXUtgjBcEYHp1zPMH
         XudkXa/PcQ/wmHYjarCcZTk6mgJjPX1h0MCdJn2rSuBqrucsWMS6GULaLg2ThQxp6loP
         aKmlcnrXaT9IzvwasqCr8kmFNjSKl2prBgwNmov4ZPzgEwzmiZIpia3X5fd1qK4FULzX
         NlkSZaGAxhqPeRfQxe7VBd/IqD64uUcux0FRSnJGhZUdCZYP8vm0uVCuuH3PuWiEpJYt
         lgj06vlVdXuViL0hEK5h8DVWbz9kyZ9CyB0xZ9BCFe+2+R/Cytj3pEnORhwWGHN7ec5L
         daZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726582; x=1797331382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3VkMz9tV9DuBAmJHJoeOTeP+tQH2UkhHPmaSVn3kDx8=;
        b=O1QmzZT7lplNu8sLzr1hcqGL/6je/hT7SDDp22yzOJc2Xf04zw0gYqr2TLyQjgEZh7
         G53vlAtTjxBeDurIbQkiky5dPfo7xIHYElq1OthxE+jlBj8h41ans82FMrXPBuSLg4T3
         p8ORayDIutYWmOuMrdpnThwe/qKTja/QMKKnT6HaLrH/ZTGgwg4y6cHD56HNShb5B8D0
         YcWnRXkWrIrJRy1GJ8eluMgwhC1Ct6IDEMZyRRDG/D85h/lGYVdzQX2Yru7jOcxYMuUw
         9BrfwXNHVgezI2sywq8q1tuq4u1F+9geSPw9Ep87/r1iqpuLuNyrNhVHADXhZXDfM6nZ
         9Mzg==
X-Forwarded-Encrypted: i=1; AL+hErGViamJyMwYRSbOqpYvF52N+XefV9DkBkXTNTan8WjK7zCuaFUIqXh7jzMpwK9KrRDmmBMTsJK6WoK6eg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFCVLzU13BDZ9ivh8L4VCHH4cdSvPn9xrONdE0EvaO+R0Qs5iaI
	9TwSpnrq/mpAf12AakNE6ZmIU5xEUaM2LLEzd8IoJfhI2aRI1wRmvAj2
X-Gm-Gg: AZFdTZd70/NwRBAcmj8I+zgl/JO/d95/JIE6vGE8mqF+actnU+WoNO1bfOzNgODfQ79
	8m6OWwOSbcgKwHl+muIRbNVL7+kxxUnisaquTiklnO1nej30jF7I6OjVjHuXGF2qR1dNzYbFwJD
	4448llLGQ7aCY87SroiYQ/4Sl/I1ESsVPyZJXl6t+EfqT54L8H1QW3T/rSYAwY0KWh8ESUc5tB9
	Yksz4CJKqT6pOc51XIDrBViErKMDOSZnEo4wH9TJWKUAEJO37Wb/uZc9g+SberiitbEHDMULE2/
	cnfDtO96VSPCy/4o+dWZRbMaERDIcEficdfWxwtLpEM46xY6CJ/A+kR2jLTeozwyFbUl5+25zK4
	gZR3fzWknkaY/8fZ8JBxmW0+OEAl3rvLskFFVaVO0NcrsSCuO7SRPRyFngcxI0LIwgubwNEr8dJ
	B1w3CB2k892O8VOUJO3cLEEmyFZ/yETUgniyfvgXNXgYZQP3IFNsahVQZ7M1djFh9iMuAOTN/tR
	HZDAUfG+BScezgwjImVb9MPAwzZFUwd52Y6RInVNHuzwesrrj+TEchygkUkOBJXTc0FvgpMYNpb
	lCC4/gT/n6U5UZAfrBM7GaWe2USxMxQniDu1uI1GzTN0NAFfiKGROqQJ45Vuq28p/OsIjs9cEgr
	Ahfy/qJS9iWVnSNavtE/PSTYgQ1N4pPiXN0hCysWHZfzV7vyq
X-Received: by 2002:a05:7301:d18a:b0:36a:270:ce76 with SMTP id 5a478bee46e88-387521b6831mr13664355eec.33.1796726582247;
        Tue, 08 Dec 2026 02:43:02 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm51227157eec.20.2026.12.08.02.42.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 02:43:01 -0800 (PST)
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
Date: Tue,  8 Dec 2026 07:42:32 -0300
Message-ID: <20261208104234.386491-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-6-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org>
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

On Mon, Nov 30, 2026 at 12:16:19PM +1100, Alastair D'Silva wrote:
> +		usbphy: phy@4100400 {
> +			compatible = "allwinner,sun60i-a733-usb-phy";

Following Rob's comment on 1/9, I've prepared a revised binding
(not posted yet) that requires CLK_BUS_OTG for A733 and keeps the D1
fallback.

Your DTSI already provides the bus clock. You mentioned in your reply
to 1/9 that you would keep the D1 fallback. The compatible in 5/9
doesn't have it yet, so could you add it in your next revision?

    compatible = "allwinner,sun60i-a733-usb-phy",
                 "allwinner,sun20i-d1-usb-phy";

I checked the A7Z and A7S DTBs against the revised binding on top of
Enzo's A733 tree and your 5/9. Both pass dtbs_check with the fallback
added, and both fail without it. This was a host check only.

The bus clock part of the revised binding follows your 1/9. Would you
be happy to be credited with Co-developed-by for it? If so, could you
also confirm your Signed-off-by?

Thanks,
Vinicius
