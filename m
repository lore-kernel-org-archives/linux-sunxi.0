Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969622;
	b=I9h8niblh1inyn4V/pciZ3MshGPZRqfMov7IgI7jTnUWoJs4qoJGmGLXG9k6dvqP7R8F
	 D/+K6uyJHp7bCGZIoJpXCiivR/6PDECtokMcgMRGZ8/0814jzMw4ZYj6PdxjLiyspyfdY
	 HodE07+FTN/DGOJm4N8PDAKK6Fc6RgvZjZnO1QAWJIsUlcJACmSSNASoaLS1gykuMEyl0
	 I3Syq//MeSaNVfOqPdhJXkWB5fQNnoYDvl4d+UoCLUWpdYqsexcFbWfonpyzZ/Fv5kl5K
	 AaRhtfjONzefTw+6hDdy3gRVQqKO96ijwoAW33t8Vohh9iddl37/2rbbRQzVK2ZNyeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969622;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=tr9RhbA750EXidKIpPW7iTBNeVh+rSiRVHeB7cfCLL8=;
	b=sto5iQGsij631s69ZDrkDFGJrZLG0ZUkZVbIZ/pr+PPyAmvpLuzgzRSSiJAajNtLiOrT
	 vbBovyeOqfDIWYoullpQv+dpRJdH8nE3rBvDgcyjoBAuByvztaPaNWhULA6nUSjGkdF50
	 WZGH28QrPMM42mZ3Hg/b9ozfBU1dJwT+zIDcGGuG4yZlIvepaAVJQKfgQRcHfJa4AbtjW
	 6k0XfOK9vKWLUgVz1hPX0aRekS9hU3/f0RErqXNFB3HUxdIrQ+D7z7H+TJq3e8bAOZcae
	 Zi1Twg3uMVqLPmOPpJlka/L5ESJ8BWPn6ORcXI2Oswpd+VrlNPHvkvmqEYxsN2b395g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CThnlIoy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A27A9606A31C;
	Sun, 29 Nov 2026 16:27:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CThnlIoy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 430291F000C1;
	Sun, 29 Nov 2026 16:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795969622;
	bh=tr9RhbA750EXidKIpPW7iTBNeVh+rSiRVHeB7cfCLL8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CThnlIoyBnBbZzj6Wfl2HvBucPd6OtH24SDeOid13kH0TgNYehvyrXAB/rlGpmiZ5
	 w7nI4jW5b/0hmbePS72tuRToLwFoEiRH3QTSjbUXNHrQbxgD2ScF7onJcMfHiUy69n
	 DI2B9uJbH8n0/IYNY1XyrgoWDO+RvqVo3VgJXLLb6zv6CZmGEhkKDces5n9qdJkmtW
	 wcAAiSeaY19Pu0Tqlk6sMBrtB38YfsK4YuMS1/kiK77CdhY2GzoPMM9MJq+/f5JMSx
	 IlvPQ8AZ4yTEnrZUOroAiqb8B3bfLXKNO2JJFTZtEG2nErVc8ub9aTeImdNSks3nLV
	 rZIrrBYwGPHCQ==
Message-ID: <sashiko-outbox-239784@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] dt-bindings: nvmem: SID: Add binding for A733 SID
 controller
Reply-To: sashiko-reviews@lists.linux.dev
To: "Nguyen Minh Tien" <tien.nguyenminh@embeddedlinux.blog>
Cc: devicetree@vger.kernel.org, linux-sunxi@lists.linux.dev, robh@kernel.org, conor+dt@kernel.org
In-Reply-To: <20261129162136.4157306-1-tien.nguyenminh@embeddedlinux.blog>
References: <20261129162136.4157306-1-tien.nguyenminh@embeddedlinux.blog>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 16:27:01 +0000
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] dt-bindings: nvmem: redundant word binding in patch subject
--

commit 8266be9dfd7dca2b497c80f69f56a5199348d6f8
Author: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>

dt-bindings: nvmem: SID: Add binding for A733 SID controller

This commit adds the allwinner,sun60i-a733-sid compatible string to the
Allwinner SID binding with allwinner,sun50i-a64-sid as a fallback.

> dt-bindings: nvmem: SID: Add binding for A733 SID controller

[Severity: Low]
This isn't a bug, but "binding" is redundant in the subject line when the
"dt-bindings:" prefix is already present, for example: "dt-bindings: nvmem:
SID: Add A733 SID controller".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129162136.4157=
306-1-tien.nguyenminh@embeddedlinux.blog?part=3D1
