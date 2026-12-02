Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223887;
	b=SdVV2w+JX7I6Ua0YNcFFUFtucXaTVB7tMk37jDOqkLKWfyXNZQxupmZMHfP0WMkDAtu6
	 Z9IS+oR9u/F3R73NhWmYolFS16Rn5Z/97PTRiCa2lDr9cN+Y4Csu9DXMCpDIsviHaGuqY
	 WAuK/5DMGY6VUz8h8LNy825+E35qB3GzSl56z7bf1CBj1FqkpKIGO8bFLc1xvcnvXEt5Y
	 EeRX8ppVp7sGXat6UxlOX4/rjchfCoIp+UzUT/C9xRN5/DBrZ83kIx+cVpQq3wZWGcIqN
	 /MZuElzNLnhzr2kHRY9UQl9KYqsgwzXA8uVmtV6VjqK28+I4mFcqsSZGZ1bOcY8P3sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223887;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
	b=Ni4FVhvtgbLOW98rKuORAx6iReWG0JLWGfNL7+0ulJ+Hsj9Vewbgtu6IotkYblyvNSVO
	 9pXimkBCokXqO0028uVayzKCL6Fw8Iqmbge0rjuMzkI+lXP6CZkTIVhh1Gpj8f9OzvnFz
	 qlNwcyI5AoLYONGLYXRqbUNr0SxW/LrYajxwCipqAAEUTXcd2zdSBtZH4ixIFyqgzxRJJ
	 DTCezttkjc+08Qe3JIg0i+atS3k1Od4HrIy809yV/6dCqK2ElGHaWFxr/2xd7FKk7xeF+
	 TM4yC1hFKBVX9eX4rLvCwIIHhxq9pRM3sCuU7ileXYAhOoVYHbs9BGLcP1RU3QEodDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=NFYvudlT;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13BF606A323
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 15:04:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A13BF606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=NFYvudlT
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cc4aa18f9afso5428081a12.3
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 07:04:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223886; x=1796828686; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
        b=NFYvudlTn4KvYtx4zB7ZFOI6/l5wUT+Ogy2VffF7cvDuJFtd79Xqp1B8XuGJ0Ux8ss
         I1Jrxvm7e7N0jmt24wbBjooyOqkpB4NRRi8BsPt5/KjtsCfucxtmHHMbYuPOz7Uy2BPT
         FhnZMvlGAkQBFrSi2UR61fWWVM1mHlqM+ezaf8NI+hTtcQNIE/XiuVUbvWnfXErsVmmi
         gaDBc93p1d69c7JXCfdJL63ICV/fMNOUStnmhuzOuAF2aP1ZvxTs8E/9iXZE0jlz5olS
         UiNY328plzjKirn8FoJT3yEJgGA35amgAOwlMouv+Ch+Wm2R5B4HAaaDjb3mSZlvX8Pj
         znmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223886; x=1796828686;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nn7PPPxceXh1SrZGx9ArSFPvy0HtZy0idUMixTC8vpo=;
        b=EqqkTk0BaQj8CExS0JQWyEQ84yXin4Qt43w0mLWkP4Zv5DhJlLpWYsrbDjmgP28nI0
         /tl0TukXZl9tLiM5zcNo69BBQcCMO3k9etIL/wUEYvqr9QqqgBEAtu8hkmBw0VujbJVV
         9mmDtx2MC836b1ewUu5leujwN2CKYb6gud0wyto2rWYm3Fhv6OzGTZxV/c0l3kGUVC+c
         1zcElSzfu/umjTI4w8iOvae0pNpadph7l4OOtKR+vQk0j01hi9Cu8dOrQEsbCTjW6zrs
         +oHSPBt8+1qQBAbXVSSBkh4MtfIxuGc3MpjSf6NEPuzXGYYRx/v7Bu+4XBYMnJVFj2my
         5fJg==
X-Forwarded-Encrypted: i=1; AL+hErHgsKXW4t7GEF+Ou/YQLYlxT3hKSUTxPb1S1gB4dg9LUmqHQzqfTdu14lNyBfpBX2kBkUrdEMpkdRr5oA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+9sRL5dfvGWsl8uPJTu1fTiSgvFj5Wvd3dKGwFi7s71vBbIQHO
	YS9pl/fq9uz6iIoflX/DzbWFcqSByiMJSVI0AY0GRr39QSQgZduOaokv4eIZohdzqhRU
X-Gm-Gg: AZFdTZfkwsWGEBcPGd6wnlRW/95Uq3l9/zQpfd640IAFYPFydh16FuLfVDmbJYbOp0M
	RtbyZ60uhnI4WRKaO3nzhOF3yR+ryUUDq2UJZDB1A+imrj35d5z7J89cR71GT5HCdzXmleS+cZL
	RNRwM49ezhKTq3wpxfbUU8ODAG3jF7BmGuBK99dVN3DkBLMtBzUZJSI8KVyE2KMWe8b6k3tm4aF
	KMtXgt2JkaBlGeyUHUyIqx9Sbu1OrT66Zv6ir/X4k87E3AIZ4mfk7QDxrfS6FwM67x91HZfoQXX
	RAeaoFAM1LSa9C5q2+PvlHsWAcW0OZM7Hxi/OZhaBDcGXSG7EP2a4BxgVV9Fnnouxkwi6TLlYn5
	+rOruqV2WF81K73af6CtG612LmCAAvihE0dCw84wRk/ckNOeugpvemdGGj4DGHoG0BUAb4Ssuer
	//YYvFsRzYzowyM0zm5njFqfn0ElVYhAOMdT4ec6Lfx87JZuEsfxv+MlZwL+JzjsWLa4yfOePwM
	a6N2QV2XadQhdKjuu0EmjBOs9RaSdab//dYeQo91jbiQctiBNJGBz6/Pc7VFh0PccIxyferknfF
	jDU7CkVBpsbmJ7srNaxtMZU4ZKSelwJ7vfykfbo=
X-Received: by 2002:a17:90b:4490:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b41c7b606cmr41838261a91.7.1796223885784;
        Wed, 02 Dec 2026 07:04:45 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm29653786a91.2.2026.12.02.07.04.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:45 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: media: sunxi-ir: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:38 +0700
Message-Id: <20261202150438.174717-1-tien.nguyenminh@embeddedlinux.blog>
X-Mailer: git-send-email 2.34.1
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

The A733 main and always-on IR receivers use the register interface
already supported by the A31 driver. Add the A733 identifier with the
A31 fallback so future SoC nodes can describe these receivers.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml        | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml b/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
index 18b28feac..a93c54ea8 100644
--- a/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
+++ b/Documentation/devicetree/bindings/media/allwinner,sun4i-a10-ir.yaml
@@ -29,6 +29,7 @@ properties:
               - allwinner,sun50i-h6-ir
               - allwinner,sun50i-h616-ir
               - allwinner,sun55i-a523-ir
+              - allwinner,sun60i-a733-ir
           - const: allwinner,sun6i-a31-ir
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

