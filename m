Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797198268;
	b=G4RLxBywtUB/YmgH1BpDyuemGAVohRQ+1UOBS8o0kTZqjwtj5tujdd2br5e59dnuBo1p
	 fLUkgvpX+iGBxsghRM6lOqXjl/aPETIf9joJaBPFWFU0+m0bO2FE6Tmf5n/qy2Qm4VXC9
	 rw4QAClzJqXds4PrlqZQahX4ucOU0f09TtmjF/VBj4VWyoFKlplID+6ckoJu2PeiMVm8G
	 EtSNhPgmPXSbJkEo45fECWRvwsXe0j3rvROeZFFU7IdYxbTvtN/jbREvaND/avtwA9RpG
	 +1xWJ5FSOIfOVaR669/BgQ8PW+OlbntIHEUs88WAYgReZGOa47SOGjYD7JyyNUMVJqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198268;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oZhl8XY44DSYiVxQ2SnlPGTWoBanodLo6jGa/NNVs8M=;
	b=xA6iU8vK/y6sZGg+ME11G+HZGMsE8wXYHWhXMpaPiXdCnPlLE2P8P3EHHpdRBPtrRDzo
	 C+pbDjWAjhIk8gdS4FbG1bjXFxYdATUG13Q3mq47E0eJ7ClEUDPKWAX2WVQu7n4ONmPMI
	 FQAXTOlKKPYSdv1IVARUR10F47+E6yAa0f4YraBTzaDTSOWJVmAFWaP4BtNJGtLboOPR8
	 GMq7TJ9HO3j4/55q+Pkuzl2GuW+5EiNArZhtDy1qW2R5Yj58FFwiyWKITTly7tYIT8VPX
	 B9FnmHxczjtuvK3UvOJxFR7TATg0fds2KJwFfmLBq43ltY+lpFEJXIrD35/Ka4fX1Hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HtFOrFP/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1D1606A33E;
	Sun, 13 Dec 2026 21:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtFOrFP/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797198268;
	b=Wn/7+UPnT9GbJ8iAj7+J8LeY5tXMS1j4rLFjRiD9UKyfpoiGqYXEDxVLmYhNlFwFxQbQ
	 bn4i4kzPE5LfLm6WohJ7R1Jxw9xogyBbZDeLu8T2NB2rPVLMqErSk0NAsyyouIc9WjRCq
	 GmJz2IZvFMh6R9U7OEK/50Y4wcf60kfp7e3bjBJg98uqVN0vDZueSf1fE1p/neeg89Nh1
	 ewm5VukW7ggTu7FEXqwWSrQ1aL7HfW/S+AhratWRsjwc6sQcabuZpv8m0lJCXIymQu7nI
	 BEBmVhKEYOilPOcwiLap5GOrf72YeChphVjg5eaXb1GCBYNO6QFhfIRCjO302/MoTEA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797198268;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=oZhl8XY44DSYiVxQ2SnlPGTWoBanodLo6jGa/NNVs8M=;
	b=JgjEGCKktrI/HPKNqZLSRQDhbt4380hicIwK05+ME0CIvpJoRD7WrUDl4YuHw5tkKWKF
	 QzRSOWP6Ey5409QA+fYe85+RqVAM8kbB2NvEDNoa99Q9UZWMEiIt60pAp1Gvvxg6ONlaH
	 iZgYfL/h+ViEWTOdR6ZUB8z4QQrJHGAikTvhKLlj/wGoGf8Q3wcXN1fwYzl1SMUKZeBv5
	 iKGBGzu8JONqHfxD8JcYmIrw46VYALuSUQ3Tb8DNSXC/NVPNlc8STb/4stTfgGypsO0fL
	 WVSvXCfWvmrce6cD+F54xvPjtPq5CRsMpsx5coGjfjDb/oyMzyCoPD8+5/Gliql+DYw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9E2031F01569;
	Sun, 13 Dec 2026 21:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797198268;
	bh=oZhl8XY44DSYiVxQ2SnlPGTWoBanodLo6jGa/NNVs8M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HtFOrFP/g06YowgOzBJubqrQtNeQXlJHlkRVCBDjMQkMSf52QD+O1gug/QmkNHGSJ
	 D4Cke2cRx2eaDnSInEoL//oblCrLuemy4PEPdCdWJOkBP+/PM2Dw6noLnBQWzd87vR
	 36IW1LBxMbgYFQY4Nsn+8eP6qvZETRBQSMP5Ljhp+4ZYixTkufJeJmYo5wzj5HaAo7
	 6jcGoPJJUCg/gcLloQJ1pNXh22nLnVAaXghwFr4xUwO9vGwuy9chY8HvP6UHp/E+aU
	 vC7XcOEChSl5DgPET/ZAbWnMCLHeb1qtDjlJrERZKLZMmkbGLtWP8YrZQMzefuw+Pc
	 ynSRLpvQ7YWiA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2746F536F6;
	Sun, 13 Dec 2026 21:44:27 +0000 (UTC)
From: Rajan Yadav via B4 Relay <devnull+rajanyadav0307.gmail.com@kernel.org>
Date: Sun, 13 Dec 2026 15:44:26 -0600
Subject: [PATCH v4 1/4] dt-bindings: vendor-prefixes: Add KickPi
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-k5c-dt-v1-v4-1-9405dbdd8940@gmail.com>
References: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
In-Reply-To: <20261213-k5c-dt-v1-v4-0-9405dbdd8940@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Maxime Ripard <mripard@kernel.org>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 Andre Przywara <andre.przywara@arm.com>, 
 Paul Kocialkowski <paulk@sys-base.io>, 
 Rajan Yadav <rajanyadav0307@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797198265; l=1366;
 i=rajanyadav0307@gmail.com; s=20261103; h=from:subject:message-id;
 bh=CCvlFMWtK4eB9/beyRJrMWd3DGFPFfUh1eDaYoyRres=;
 b=aavVVR8uu2Ty+Kb1XxbUrPseQ0Mht6FQm6XEJH3AH1cTHadRWXS3PZaqHUKEhHkN28w5whY2T
 7jYWv5Pr8ygAPfhfwrrhKbCfkFrdAbr3KoTYHBLyL7JW+6dTCjmIJny
X-Developer-Key: i=rajanyadav0307@gmail.com; a=ed25519;
 pk=4ZPeiP5qrv2b44q/Obxi2koUS70Q6npbttJnpUoTlgg=
X-Endpoint-Received: by B4 Relay for rajanyadav0307@gmail.com/20261103 with
 auth_id=1391
X-Original-From: Rajan Yadav <rajanyadav0307@gmail.com>
Reply-To: rajanyadav0307@gmail.com
Content-Transfer-Encoding: 7bit

From: Rajan Yadav <rajanyadav0307@gmail.com>

KickPi K5C with Allwinner A133 SoC is made by
Shenzhen Kickpi Digital Technology Co., Ltd.
Add a vendor prefix for them.

Link: https://www.kickpi.com/
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Rajan Yadav <rajanyadav0307@gmail.com>
---
Changes in v2:
- rebased on next-20261127
- moved AI note from commit message below "---" line
- the trademark sentence dropped
- the subject shortened

Anthropic's Claude Code (Opus 5.5) added the 2 YAML lines in v1.
For v2 it rebased the patch onto next-20261127 and ran checkpatch,
dt_binding_check and dtbs_check.
I reviewed the code line by line, ensuring correctness and purpose
of change.
---
 Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Documentation/devicetree/bindings/vendor-prefixes.yaml
index 5471a06f93f1..a67f9c1c8967 100644
--- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
+++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
@@ -919,6 +919,8 @@ patternProperties:
     description: Keymile GmbH
   "^khadas,.*":
     description: Khadas
+  "^kickpi,.*":
+    description: Shenzhen Kickpi Digital Technology Co., Ltd.
   "^kiebackpeter,.*":
     description: Kieback & Peter GmbH
   "^kinetic,.*":

-- 
2.34.1


