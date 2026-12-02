Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223878;
	b=HjzTSE6GBC1abY79axWl1cC0Powl3zvFaAg5cxVQaU+WmlYlYeu0rzaQjedszsv84N9o
	 w05Hbg5zrTnaJEhCMrXOXi7H0OCnCkrqMVCxt/FMBV/OAT0Nq69FiAnkCG1iINquesCzg
	 lu8SUDWFVHcMoooyKeF2bUhM2+1Mx9q1Dy0755CHk0ZYEKkTHWW5uUQRCz+9oFvBFlxcs
	 H3EbEyL38SxnaRmfP8cjoSHrLcEpAk47HVOeWeZGqFj5ziiimDyz7p1jeKSpy5EAI0K/N
	 dsrPKmKNk/FXKPMEaXPL7csaeJng20BlTJMosyEC/tNXJPTZSrsvTow3u+M9q+2hJTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
	b=MTvpsSE+hYh02M4VczyUCxAnU60UdBjBaVQBloYq9RYFm/cLnAn0sht756Klk74hsxy0
	 +4ot5WU9y17qVrzsL44jFzagCg1LjleAZx5QuD1469FYEy3WGyrdOikC0glNqnF8DaH5v
	 hALFgH6gRPMKGvrl1xBWBQC9UFgW0B1njGOJw5IcjJlv/LJ3rTOJuQs5logC7h0AFFQJG
	 Vmx5RDadK+7tfJ/SEH7/rxfgySlAEmdm1pfi2Mv+B8HWMJGBLArSDdJ3bf3A6IW/jm4ua
	 GYFjotgqixP7NsqyNazR2J21/rjwZtGIRB0oOBaTxf33qJJgtEOujdS3QZgH5Gzv7HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=embeddedlinux.blog;
	spf=pass smtp.mailfrom=embeddedlinux.blog;
	dkim=pass header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=u476f7+4;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62BD2606A323
	for <linux-sunxi@lists.linux.dev>; Wed,  2 Dec 2026 15:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62BD2606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=embeddedlinux.blog
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=embeddedlinux.blog header.i=@embeddedlinux.blog header.a=rsa-sha256 header.s=google header.b=u476f7+4
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f11330e550so31450955ad.0
        for <linux-sunxi@lists.linux.dev>; Wed, 02 Dec 2026 07:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=embeddedlinux.blog; s=google; t=1796223878; x=1796828678; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
        b=u476f7+4k5RcHInOgFKpWXW5jMZ8USjuPxI1vsp7jcRWrRQVPnbzFELrYDBLoR7CGw
         /tvG1UQCLm7b1O10K1lZrRjjU3GoxFWnlDHqxzCgRmyVk7zHhoqvkT5r4I4LPT4xHtSJ
         B0CZWGarpysdEj0ZU+5GeVJHX89o/rL+508TgR79BGqaK3TjNAYUDbdw6LoKg/8QuiXv
         h3zcGkWVBWQjhjE8hDJNj/uUKvg8howTnin0CfN606mX3OJMymXKLIXoareEVNvrvoI7
         Z5gNEtruANJizSL8i4kRZocb+cl97h0zBtLAeHmgXJOzkkH4KS38OMrTVN/lLOc8vHSz
         i9mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796223878; x=1796828678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GwNdv9cJBEkLrDRK4CbIapnfE31QypRITKO92oVmgJM=;
        b=hENQgKdjz8e1cmK1Z//B9wirY0cpsVKYp/vffld0QaMyK1BH3CB69NmkRIc88hJj05
         LR+9+C5w4PGTy/A6Zkwax4KcyooKHntmthi4RWyopW0dM6pDNjFoTpHnzIF9Oqw0o+t7
         8eBQZdprO/4FXDUEMlr7OC2uyc0qQUm8GOrtGYOFK3GrDQAwm6B6aOjUEYqWEzL4e8Jt
         dqVFuwPCKhiB7kZ5FpBEdNM1wne6lPHiSG+f1iPkMluz3PZJyHQjyo9Hv5Eru/eMjabp
         HnlZ49oTDrNeC+UJGRmMJaVCiz0BfZdLT7FDQf29aSsvm4N/9W3i0kq+SHojzOhkrrPp
         hHxg==
X-Forwarded-Encrypted: i=1; AL+hErHVPt3FwkhYDVyIWtTBgZjRMKYRSKE+Czsc5ykNHNjk2I8tFzNo2p7hoKBwBx46wtg/6MF8bCuVHqp+JA==@lists.linux.dev
X-Gm-Message-State: APuU4Z9fPJN1cSvC6buTVpA2O4d7g5MQVGX9aZcTOdWq4sQO7Z1j7cRj
	rSQA0Y7HgcXb4uR9UMy47k8XM3zo+BrMVjuZKU4ERUqcbYKc8cygdlUZEvhM5Xdeo+Zf
X-Gm-Gg: AZFdTZeie7/KjOOBx6FMaxBe4QLM8Wx0EZ5ywDqLwfsw2d1vAnd8tO02MOFemjAI56L
	vd07iEhuNWa/pkiK8tYBS/MWc+5Udljob2WP8MuMKhFVgHt57uvVEzsJu1RCJBCAVT+pqRhU1mP
	f1wAHwhh/s/v0zP1IpA8LxOWjJ1tyFr1zzhfzRV8qDTmpupJA6IEb07fHsGsz24OsHf2sR9jeJY
	GOEuQ93N+pdKczWWJhxxmqtpK2Cwx5KDUMWosI8A7DGISD62k/0wBDx7yl7dFKBdO2GtncgJWTS
	1fXP0k7pyty3LPUTfqJcpufjRIzIGdRxDToCk494gU42MICRFF+jFnG4BMZfDudfcexUw1xseKi
	aY+6l6FVwQUtGfmdW0qnswINDOJ3VK/7qA/wMkFJLr0tI1Rdg++U2tF37BvR+E3v7nQjY9PoSmh
	6RS0fiIo4b0905jmRSx0lXCkSHrgm5Wi1D5xVr2e9gCEREWG0dm86RcMBtJbUIwZmhmpz7GovLm
	FukQtpqlPYLEVayA8eplzN4qD+9+TndTWajadBre+WqUgbn5L9v8bqEMChEnBenkuUB8P1sSM7F
	Purffqjl054zKB/vHOn3b6fqSsbCwKl/hFrb910=
X-Received: by 2002:a17:902:d54f:b0:2ef:ed25:5150 with SMTP id d9443c01a7336-2f03f1a458emr426056795ad.26.1796223874606;
        Wed, 02 Dec 2026 07:04:34 -0800 (PST)
Received: from ltu.. ([171.245.23.133])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f191464sm209171745ad.1.2026.12.02.07.04.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:04:34 -0800 (PST)
From: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
To: Lee Jones <lee@kernel.org>,
	Pavel Machek <pavel@kernel.org>,
	Griffin Kroah-Hartman <griffin@kroah.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-leds@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] dt-bindings: leds: sun50i-a100: Add Allwinner A733 compatible
Date: Wed,  2 Dec 2026 22:04:26 +0700
Message-Id: <20261202150426.174248-1-tien.nguyenminh@embeddedlinux.blog>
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

The A733 LED controller shares the A523 register interface and can use
the existing A100 driver. Add its compatible with the A100 fallback.

Signed-off-by: Nguyen Minh Tien <tien.nguyenminh@embeddedlinux.blog>
---
 .../devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml     | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml b/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
index 0b73fe5b6..626bf9b2f 100644
--- a/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
+++ b/Documentation/devicetree/bindings/leds/allwinner,sun50i-a100-ledc.yaml
@@ -22,6 +22,7 @@ properties:
               - allwinner,sun20i-d1-ledc
               - allwinner,sun50i-r329-ledc
               - allwinner,sun55i-a523-ledc
+              - allwinner,sun60i-a733-ledc
           - const: allwinner,sun50i-a100-ledc
 
   reg:

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1

