Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796037953;
	b=JRvrUEQMRJkCUtRIUPAFBlkK8LIJoCjd3WXiAP/dlaLuKClTHyIIqDLDW1W/jX49Vy7p
	 C6xhODR4lc/6EDghJFfnZ6oJGHN2XlbqCoR84bbeMiyqe+hv7GwINupE80vTbUn5cmJM1
	 lk+gDEli3AC/y3OiHal284wSv2vQYUDL1CpjmX5/JvjwDLJNv3n8hN7tmmSj38vRCEixK
	 kFCS49BD0kzM2HiRwlVkvxPCIbP5GUalmmW4iE5Hld3U89Xi2TSDbfdBElWQlO0NENOyN
	 UsvKENJBzOxJX7RrDDgPQsX80YJaSmeHGB2zTEZ7gc6cCyP5NsUjP5B3cZtxWRRWWOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037953;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
	b=k2JZFr8fktqstoBdZYuP+T1k+cpzf7A7dkPJfGejz9UCr1WCZmGBsBdmyp/DTKzVpVSN
	 bA75M6I5H/a2mgzZrdzI5J7PXRV5ogmd2llNnY1ycSTNzZAmlerZ6S9VWq2V3uvc6/tUT
	 2IIw1QZF/IUh98iP74XVshgRHHBQGpVf7S5YIK+AzCW9C+sG9kOHnIvi2kyv/KrhSwHog
	 vYRz0qc0SBADNguqdn0pAe6pIIlsu/B65FSxy3vecDOO+dRRVvDMkjDyfh1Fyr7buaGXq
	 oGEjo26ogNI0rJCTocGO4OSDzZ7GFuoGKD2RD4Lc82gxUqMgP//usr/8nn6L6/5JSdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rncWb8Nr;
	arc=none smtp.remote-ip=209.85.222.52
Received: from mail-ua1-f52.google.com (mail-ua1-f52.google.com [209.85.222.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E26F1606A325
	for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 11:25:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E26F1606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rncWb8Nr
Received: by mail-ua1-f52.google.com with SMTP id a1e0cc1a2514c-99c042cee7dso5430644241.1
        for <linux-sunxi@lists.linux.dev>; Mon, 30 Nov 2026 03:25:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796037952; x=1796642752; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=rncWb8NrXDyqpiwiqgZz1g1nBI6+F+XJrcHM65O++WoxMCC/vbjY77Gz5UMQgJPoH0
         PfrVpFo48lJ9jUq1u5mqij6CzX8v+8BA9XtpeoJGm91QdR+A3a+oU+6j8Ap8nkOMksvC
         ammVHmT4+wODDFKoVP0NpzGeCNimoSNwpFBh6zGYW1x/GyLMTXVYqyfA0M0vi7wP4tc0
         7px0FZg8bMm/u4CcQ6q1RwxGdLSt/mfOrBa09vdcnmXgvU608YboqBxrIw5SHIkRkXj5
         5fOUmAYWz5MbRCc6GP/ROH5GQqrgc3ZkrjJBJ6+ZIb4WT+l5ud+l5q4V1H7snIOeUmE/
         Oc9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796037952; x=1796642752;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=67p42Ur4a4Bar066ZWMmJIoHasjU5SPFeoexw1QiZaQ=;
        b=KQwwBcwqzkyzyxkXnYzCp+/3AB4aFU4r7gwu/FpehKX9/tR1wgPLxn2tJMC3Ornm0J
         V2oy+hIB4LGoOKwo2FauEeyXnXV8E213qcSRw/wfiQyvNe5jR/XmlASHAnZiDZqKhnFc
         /yQ1kqbLuKdFAO6Pz71iKoFX0w6JeakElgGKwb1Aiimy8GXAzLR+/UmGRQI/CXZ+4jED
         ggsvBEyzDeb6eSGa0hvH8FOFZJx1gk/OIP2PJcnuWgpWrIT+CJ8TKvZgoNeC7wTEQdOm
         RAfqBJV+E/ojbJ6scalosaEMyXP7OxzmiFzKgb1Ys25K++rbJ8G/HLNtWc4iTskIDl5F
         67Iw==
X-Forwarded-Encrypted: i=1; AL+hErEW6Sn9X0FAcNkqSLaH96Yyj7FsRdeLyHLKpGLNlT1nx+mr42xAelu//WQHLPASn8Yv//sFzU2LseDcaw==@lists.linux.dev
X-Gm-Message-State: APuU4Z88lYos9smAkYoWenw3biT09SB/zOKxQi5JFq6doqBvSw7K3bM/
	+/t4NZfqWYncMxdkvUhIVXk/kKTSDzdvU7+uFUeoKoD4sKQ3OQufo/TT
X-Gm-Gg: AZFdTZcQuFW8o1rriShtjfq36PRL8SrL6OekZ9RYJP5BLi9yadpQxd6F+cDfTuUUcri
	9qTTF5WWNwbtCzKV2QnFC9WJB2gj8tNciAJoF7pcA/KAhS45/1uKLhvolG8oMy0ozpLppszGcxZ
	vjnNxrDvORsr0Zi4QE0Ug4kJDW/1XtdBj6zdA45qfAyHJ3EQE++AFi6EtSx7a9KFtaCk2OMVxc7
	gw3Y/rp8noVp/0Py+exGRw0yx7ud5BMzhq6foWHreGxbS0fqJC/ryvfg+4BI73thAgpKahg+6h6
	eWyt5JDX8tYIhfL3RZBeZE+zKLbAlyNgLTBRvUALdht7Tc/EP70ycA3Hb5OEqRosOGqxA9to9qO
	8IfoRiicces0nhcWl3MfgOIhNJa2HqrH6G1TdLuZvAh6LcxLL+t8esYI6Aq1z0O1JSYi1chcbDP
	adccMOT34Iv76KWAq0miZxKUtv7fLT/YFLDAErNl3e+0wmnNoYV0hj7Q983M/FtqHxNMmaM+Zda
	h+e5VcEPRcuCnG3sCvv+1oiXcJioLp3ICn6lMtS9AgZ+kU+UsMMJnzLLRGrePqv3JOaq7Jd9Ice
	T1LI85o4dh+d4ofoA1rq7OXCCaDZMiL6nGbVPt46sijaGWIh4zJjEhEA604esyJPMW3w5xstnWe
	9CIpIlHYiD61fsOsn62CiHvfQ8isXQsw0VKRrh7bs0XxqdtPc
X-Received: by 2002:a05:6102:580a:b0:7ce:6289:314 with SMTP id ada2fe7eead31-7d7393fd96emr20346647137.14.1796037951855;
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:ea7b:56e6:1aaf:485f])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e08a02asm33582313241.11.2026.11.30.03.25.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:25:51 -0800 (PST)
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
Subject: Re: [PATCH v2 4/9] phy: allwinner: sun4i-usb: Add Allwinner A733 support
Date: Mon, 30 Nov 2026 08:25:37 -0300
Message-ID: <20261130112538.48119-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130011623.3475209-5-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-5-alastair@d-silva.org>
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

On Mon, 30 Nov 2026 12:16:18 +1100, Alastair D'Silva <alastair@d-silva.org> wrote:
> Enable the PHY register bus clock (bus) during PHY init, and keep PHY0 out
> of reset and SIDDQ while any PHY is active.

This overlaps with my A733 USB PHY v2 [1], which adds the same
compatible and of_match entry.

My patch clears SIDDQ in HCI_PHY_CTL before deasserting the PHY reset.
Your PHY0 reset and SIDDQ handling might be complementary, but 4/9
doesn't include that early clear.

On my Cubie A7Z, the current order had USB1 enumeration failures in 3/40
warm boots with a separate local PHY tuning change, and 1/31 without
it. The early clear had no failures in 60 warm and 10 cold boots.
I haven't established why the order matters, and the comparison
within the interleaved run wasn't conclusive.

My driver patch has Manivannan's Reviewed-by, and the binding has
Krzysztof's Acked-by.

Would it make sense to base your changes on my v2 and keep both the
early SIDDQ clear and your PHY0 handling? I can test the combined
code on my A7Z.

[1] https://lore.kernel.org/r/20261116105544.669029-1-vinicius.eduardo.pedrosa@gmail.com

Thanks,
Vinicius
