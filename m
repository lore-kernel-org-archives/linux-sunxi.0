Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.225.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492685;
	b=1BL43A9ffjvQaILB32DChZRlbtgUEw1lWLms6Ct1ZVH6KyYA9A9Orm4Kiq1wMQOG64Ij
	 C9ICip5bPAlSIux9VG/bwuls2SvZohlmERMCPS7B8ljlYzki11avgA38fzVG7GSPJwH02
	 MRfknG/gIi7V1jBF93uw6UdFHF8sH5CfgUuS1MgWc94qbDGj4Ja3Hed6o9zXRcvqbxzQp
	 uLs6zQpARx01WvNSM/GHDjlCI9mvSU5BwgBWS0swKQwGtaqMBzDvq+h2uEdPfMEERoPrS
	 sCWisqt7eaXejVI63xiitU77rWhEZvWjE2mccSJsoCwexfBkS/zmg7L+TnqwcJ0IGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492685;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
	b=NipGNNXWgIDUTn585gBJpupUj0CgHegpz7c3iqDgcXiH1A/J3eYYly+Bz0QNChxih2Go
	 8gpmR3ePUHANTc16o8BYdzMnhvgAQCFexeNGuYf7VC/JO8w3ql8hjv4iGnAESbCSMja3W
	 mZhlJPHFytmwXubvJxHnC6JHhkcGT4T+bcar15W7tnzsKblgpxDcYdSYX3gpl0OsGdqMl
	 IPZOwl5AoMIFNHJXmMWgOrAh8Lrp84Fdv0P0H4Lu/qlhYOwcmuRaILxfpJS/X3rKd1E3o
	 hWcVz91dGCo5SJ8Jx2oaQbjcX6UbQXbT04Kqy7DBQ/KwgnOJuCfpJ2tOLv2hHxzGd6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="eYvRfo/k";
	arc=none smtp.remote-ip=74.125.225.136
Received: from mail-wm2-f8.google.com (mail-wm2-f8.google.com [74.125.225.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA81F606A68B
	for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 21:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA81F606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYvRfo/k
Received: by mail-wm2-f8.google.com with SMTP id 5b1f17b1804b1-4bf3c189f5bso1196445e9.0
        for <linux-sunxi@lists.linux.dev>; Mon, 28 Dec 2026 13:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492683; x=1799097483; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=eYvRfo/kD10YaqKCrq+gM8sDAC75jwuMgcykPfkHLlvdxeCVvQPOWOcQBqG5SOykJr
         anMYmJcXSRNOnsS4Vn2XJjyBpgt2s8EFm18eUdbnmb6qRBwOcz6xyOmBokudZrXDsja4
         wZkiYTqev2FXRbC6vgirThh9wn9P5uszyzz/9FuEFmPwHcRQ2eD1Bmo+jf3FvkEN/+AI
         gpf9KaCJ1361eC9IC5u9MJXj3DjW7b4Q5ZnbSlUYBcDHOr7y6g5B5o6hKkFNIuFpn7Bd
         aUvg2H7aTSTL6tkJrBqe02EcarQIFXdjqc4U7eig1jcirr6A2NQ+igG4g4JDdCkpZFqn
         usyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492683; x=1799097483;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VRMrkDAp+z4/R81cFHQJ3IXlltfQLlgvlnokBGsHQJM=;
        b=XDy2OinrP9FxITLXMLEItk5N49mI+2d672Ewwj2MIcA1rDqh35rJSglXt4HbGfX+Fx
         Q9Y+8psPrIi9m8Z38xU/ezX4QhkUl+D4tOa9mCRKgZzAxrWjtbVCrt1frTW4VxTHawtN
         nzOQ24sVuBnGgldQhC4T6a55oqwyKf7avjH6wGPLMlMqQB+wyJ3vOCB/wK+1S4wwH8I/
         y1Xmzzco04kiE+C8jcRN5afSpN9bKo4lnFDd0XHIzCzSJqqD9zDiTaWNfxASKVGHtqeb
         n8/6tHqdZqUVc8O4Xw6CCWwMbAp4X3GDsxLIJdU0uZIsiW4atrWkw+9lNhQZ+oXqz94T
         Q7Cw==
X-Forwarded-Encrypted: i=1; AL+hErFGEuk98boNuGVrzoW/ujhByxcKplJVxqHX8Pau3ulqpVjru44HlT5/4mz9ihjI4Z9F4mBOfXuPSmc46g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHvHc9QGbBXP5zMWhsuOEFkfG/FXOuthgzhHoOXM6Upv7GDUJw3
	94YvugqVf+7LH35E/v1MWs7b/VkxfiyESeq38FPrQsF1ddSjw8ZH2LNd
X-Gm-Gg: AZFdTZeBX4mPj7mz1btxvXeK3SaXd7t2f725WdlpMnOnCD6dXa6FbFr6z7mlbh6/obl
	kwe6+iSg28ETYTBWXiAolSJEg2ZDzUQzkuKBa33WfAeP1Ok4rbYRZTCr7Ippz8OhT884RJe2/cY
	6vTCTowmcZ3VmTE5nppk9qm9Gz0VGpNDxAfqG6p8meN5GUe438b7sQ81+z0HJP/43Q8567UhnSa
	o3Sx0AFMjq+MaWxtrJHVanY744kxajN5f0i0h9mT4SjQ4oeZMErse0WcuJ58iGCehy+r8NBsMBU
	8IRAHoQoWKpw/zlZfV0YGlKwMuGc4PNoRu42eceOvriniHIjL/rGMFb3itczbzT01N+RNkdMFqV
	cmrzlEho9x+WZtjwI8AHh/Uo/iffnwn/m3Ox5daY4hH6piF+5aQEEFdTr2uoQwSm92TTmoV/CDw
	oSNpydtC3t436kjz15Kkvt8AwbhEW9ueye2WvzlmqFqRc1P96XBlt0H8VcJLrrVFZzsTIb9WptY
	cBuUJ4Homm1FHISfZgLgeN/GLIlymNsSGlhhvtxpB9x8cuEHuWd8ngjuhdxDVaAQlHPdsNQjZuG
	46czfe4aMX7r0kGoaahxnJOGZ7L8XcqxREmz17zU8H6or5KqFSPY5cDpQXGb+t+rxGukMCj7lp1
	TRBZLQ9LuM7Ib/y/4li1HvilFDNSTAZPAxxslc5NiWv/u1QuR6imUgw==
X-Received: by 2002:a05:600c:6610:b0:4bd:c1d2:ef1c with SMTP id 5b1f17b1804b1-4bdcf8c0573mr310945735e9.32.1798492683080;
        Mon, 28 Dec 2026 13:18:03 -0800 (PST)
Received: from lenovo-5-pro ([188.25.171.11])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm394346515e9.4.2026.12.28.13.18.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:18:02 -0800 (PST)
From: Alexander Grec <alex092lap@gmail.com>
To: tien.nguyenminh@embeddedlinux.blog
Cc: wilken.gottwalt@posteo.net,
	andersson@kernel.org,
	baolin.wang@linux.alibaba.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	p.zabel@pengutronix.de,
	andre.przywara@arm.com,
	bage@debian.org,
	linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] hwspinlock: sun6i: Get the clock and the reset without names
Date: Mon, 28 Dec 2026 23:17:59 +0200
Message-ID: <20261228211759.467573-1-alex092lap@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
References: <20260927025626.69614-2-tien.nguyenminh@embeddedlinux.blog>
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

Hi,

this is needed and works on the Allwinner A733 too (Orange Pi 4 Pro). I had
made the same two-line change there, the patch id is identical to yours. The
node is in my local device tree, the A733 isn't described in mainline yet.

The driver probes and finds 32 locks. On each of them a lock taken through the
hwspinlock API reads back as taken and shows up in the status register, and one
taken directly in the register is refused by hwspin_trylock().

The API also takes a software lock, so for contention I used the lock register
directly: all eight cores (A55 and A76) added 1 to a shared counter 200000
times each. With the lock the total was exact, without it over 80% of the
updates were lost. I didn't test against the other processors on the chip.

Tested-by: Alexander Grec <alex092lap@gmail.com> # Orange Pi 4 Pro

Thanks,
Alexander
