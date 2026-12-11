Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796964494;
	b=18YZaGA6z3g2PYsPlgCliFoU6vN8jrq9fwDqGQ8IwI+l7qHMLRU1QBE6ZozBP/pD/NwJ
	 Ie7B39l1FdTMqF5UQ/up7GFN7wftMGSgYf409kiix3TdelM3VrYq/2ljg4vA1NoLYrcYL
	 UslHZEZVq+OI9wdcqGmp7GCwr98xzEbwfoQlBzvBDaIjnsUtFjxhx+gkBzljFGgkPup4t
	 lpZbr9mxaVhO8SbhD2f/04eGJW3EWIn7FMrVzmMd6sUcGpBfaE/0nz4iUSq7KEVTG+89x
	 EONmRdsBJXw3Di1aOxDSf68LzxA21rEfVo9VEZsL1wx7Kb6IKdJ4hzsljwOXQ7bwN1g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796964494;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lKqqmgVINwNtskMSID/jKwXDCicgJ0uk1DK8DiNWyHk=;
	b=0ZQP3qkHgB9Vx41QhOPgCZQ/yYMp6Ckkme7DIFpltSqUzg7cLNR91R6djSv4SNav8Oeh
	 Uq8ORHlkLSP3C8cvEkj/Vqzqngu9lBVWYmpbwZ4kIz8sc0YIBG8/aAkz72fjAOn4BlO0Y
	 A80EvxHUuEDwBKvT6aTnHxE5/q2U+Us42CPf09dRTa/3mnCo97fyNS01eufCV+piq8LJb
	 kf5RhhOtG3ygiQEuXyijF+SoeamA6u6BPgJverEC7M0e90Z701mlF5Nf1DitFR++8+5kt
	 dm1ORPM3RGqqGXxAlgPT8Kyl/BfKnTy6NNKzMrZbwf4rj7B2LekN4Gl/JswN4qEp6bQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZqeTmpD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90523606A31D;
	Fri, 11 Dec 2026 04:48:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KZqeTmpD
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796964494;
	b=lGLhHB5G06ZG1vEZwVLS5K3qMqFo/MZCGsZKZMN8nyn69TG2kao9KXDcnNrBXOiQGT4E
	 LyGrrN2Kj02FRGVCmQbHQfjal2mOU/qGMQzsTzxA6hc6eqDSxZeVMULd7JwCFg3a3L+IF
	 ogeHi0dHLvW17lK7MU//uNkZtHgqlji8Qn2vNEWO/LZyT7ZJRpIBekvyqwtUpj3b0Ul/O
	 Ld3IKbL6E8HKAVFbDfamwXjlQPS4sxTnb+fBDNdL+s3CrMHTXAcvdzp+zGrC1a2VD86tu
	 L5LGhViC8p8daPMLulMYArq1brHU9IsOd1M+w8on9TOq4Z3q4kCLqewFR0HK0upHYgA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796964494;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lKqqmgVINwNtskMSID/jKwXDCicgJ0uk1DK8DiNWyHk=;
	b=FyDHHP0Sc5cu4ov9Bpvz0vwqxqZlTEFhUYMhNyJnw9JwhJhi188iwB1WzZdSVDhdtrCv
	 sX0k/N5bQBKjrh5vcCGQSe+HAdj9jx2ORtyMHAXilsRwKjgcQLtD+YA21jAKQGc7syYUo
	 yrB5/cOBv/OinsG2Vj9BBSk72jnGus/dBCJNQVYSEjYzAJGLQryRZZhyl8XknhBh649/a
	 lxQf1sLPSyiON0z/Ysy1R+YtlPAvJbVziK9BDzDMMSCMGRq53k0Y6udzlLk9Ak/rwnZk1
	 07ZIXNoQeuVl6aRiLjCo10u3g9oIMXsyPrjP8oKmbmNeaH2EfG94ZyHujxJ/NEh6ovQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD9CB1F00A04;
	Fri, 11 Dec 2026 04:48:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796964494;
	bh=lKqqmgVINwNtskMSID/jKwXDCicgJ0uk1DK8DiNWyHk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KZqeTmpDQVp8w3xud3poXz3tLIdfiOZTIykpEiXI8lrAyO1kfTiexI6f4PeWlY2BJ
	 fjgyvOhemaPU+HfEY93MIHjJT68mZx7ZcfkkZxrMWIqZzihrLhLNhFXBBD078joGOd
	 BYJ19jOY6Z0o876vXYsLlwEwoncim2mAHcYMX0b1EdJlEWjH24o3feDKZ5VZj5ISoJ
	 9VXnXE3IwUgCkiiWjj/UCsDVuX+wD6Xz4QbTNAqfdjM/iH66qXvAS+a3R26YHT9yfU
	 MD8VPEU+0DiRTShQ5lnNs7LOyQhcm/RpgC7vi7fwit5YW2n5CXnLrp6y1jdoMdsuKl
	 cYF/m3Z2zgVhg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5A850524D8;
	Fri, 11 Dec 2026 04:48:13 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 04:48:12 +0000
Subject: [PATCH v4 1/2] arm64: dts: allwinner: orangepi-zero2: Keep VDD-SYS
 at or above 900 mV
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
Message-Id: <20261211-h616-zero2-dt-v4-1-51730d5bcd90@gmail.com>
References: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
In-Reply-To: <20261211-h616-zero2-dt-v4-0-51730d5bcd90@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, Ryan Walklin <ryan@testtoast.com>, 
 Andre Przywara <andre.przywara@arm.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796964492; l=1135;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=ro/WVVeFRExLTSX3U6h3F9l+kQXPj1CjldeIPBihqPU=;
 b=lf28fxloFVBY09M3gvrdYDmoSJnDACXARsFcBWfwIGd5pcfV7sPb+/HXY0TqdPter56Qo+XlX
 SYawhJ+ykMPAbNsiKC5jDer6HPpJQ1B0zmFkUPp6xQETfFjcTglAk2/
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

On the Orange Pi Zero2 the AXP305 DCDCC rail feeds the Mali-G31 and
VDD-SYS, which includes the video engine. With GPU DVFS the rail drops
to 810 mV at the lowest GPU OPPs, and 4K H.265 decodes then produce
corrupted CTBs. Raise the regulator minimum to 900 mV, the DCDCC power-on
default, which is still within the allowed range of the lower GPU OPPs.

Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts b/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts
index 2f8a16d1c9aa..7053b725e3b9 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h616-orangepi-zero2.dts
@@ -114,7 +114,7 @@ reg_dcdca: dcdca {
 
 			reg_dcdcc: dcdcc {
 				regulator-always-on;
-				regulator-min-microvolt = <810000>;
+				regulator-min-microvolt = <900000>;
 				regulator-max-microvolt = <990000>;
 				regulator-name = "vdd-gpu-sys";
 			};

-- 
2.55.0


