Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404431;
	b=VdpEDz3dN3ly+rm3R4GmrQaLlfITDHdHQgko4kwpSb/vQCKzMQQuxD/XmWHMYoJHn+EG
	 1zzZKBysXvPjB8G/iEw7IDK4nFgJ0iqDd0jRUqxzH96keDaVKs407psmRE6sqYnTz3uB7
	 CPDxZ5W5wLnCX9m7W1il8sTAzZR9eu7l+suUZD1+Zi8HLBk18pk2z61CaV43RDEVNTz9Q
	 1eCiWttznB43gQkNHNnrDkuHi4RCr2jncw9gJ7NA7XAKwn+sej6lCtQuQR0TKoUZp2588
	 5JgiDLM/19W+DTv2yro8OXsc1Hn1RiF9o9v2budW72PEZ4GnBv1fw1pV8CjOJ+QEVPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404431;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=T335nqIEJtBjASRuQPdjEQD7SCRSBJ+wKGGMpIizaIo=;
	b=w1tf/nayWCSzlZGMkUQYyar5Fh4RG9Q38FZ4M/KgFrVjoUAZZpQAwRGFWWGvRsXJQTM5
	 e3LNbrpZbgJ4kOvoIIG72QWY2VYGWF06ca2aBfTdHtelGo4JllwUV4W/+LkORCnvsARPO
	 icJEHIa+R44uOuGjt+ePq3oUe5KfB5N9VGqWQgn6OUufAz/bhSf7MVGrDr7B09OTDqyc8
	 jZ7Hx6GZLhIcZ4kqNT0G8H9/vd2qv440IOxeX6he+Ql8bTY+cua2KFpP6K19zI/7A5FnT
	 hUGDfEvYWS5m5mTXjxP24vdArkkQHFitItrxnAQoxAyPsez4QvhtDjL4n7jxvTh1BPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2zF66Dq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCAFC606A32F;
	Fri,  4 Dec 2026 17:13:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2zF66Dq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91D241F00A10;
	Fri,  4 Dec 2026 17:13:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404431;
	bh=T335nqIEJtBjASRuQPdjEQD7SCRSBJ+wKGGMpIizaIo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H2zF66Dqh+oXrnwEnKoAKH+lLifETrRM3BsXGBI6ENOXLjwpG6sg+BTv39ka18P7G
	 MyQ/xUYNtenmFpXZWHh+56bSJI6pettGOX0fWxWUvAVLRbmdQuDk7cpOPAmjIZybWd
	 T9RqBUdLMXrLV/fdZFB184BOdb69vwNkHy00VhguV67plRfJjpj3ht7Iv7ypiMRzdI
	 vAtcPu4pe5b7b+hruWwKApbWEabCG/o5RbCRZWaEb0Ze1oPTgO+G5SqGJEhMYbVIlv
	 TzDkjyUF4XjdhFaIzLZO7qg0VOkT2khjhtOBZ1gxoJjCi4mNgcz2r0fqlaMICg52Tm
	 ynQR/EIHJgaGQ==
From: Chen-Yu Tsai <wens@kernel.org>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>
Cc: Andre Przywara <andre.przywara@arm.com>,
	linux-sunxi@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	=?UTF-8?q?Ond=C5=99ej=20Jirman?= <megi@xff.cz>,
	=?UTF-8?q?Cl=C3=A9ment=20P=C3=A9ron?= <peron.clem@gmail.com>,
	Jagan Teki <jagan@edgeble.ai>
Subject: [PATCH 6/9] arm64: dts: allwinner: h6: orangepi: Add cpu-supply to all CPU cores
Date: Sat,  5 Dec 2026 01:12:56 +0800
Message-ID: <20261204171319.745792-7-wens@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204171319.745792-1-wens@kernel.org>
References: <20261204171319.745792-1-wens@kernel.org>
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

All four Cortex-A53 cores on the Allwinner H6 share the same VDD-CPU
supply (AXP805 DCDCA+DCDCB). Add cpu-supply to cpu1 through cpu3 in
sun50i-h6-orangepi.dtsi so every core describes its power supply.

Verified by comparing compiled DTBs for all four Orange Pi H6 boards:
all four DTBs only add cpu-supply referencing dcdca on cpu1-cpu3.

This patch and commit message were drafted by Antigravity (AI coding
assistant) based on the board schematics and user direction.

Signed-off-by: Chen-Yu Tsai <wens@kernel.org>
---
 .../arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
index fbf881ccaadc..f77a6c496a75 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
+++ b/arch/arm64/boot/dts/allwinner/sun50i-h6-orangepi.dtsi
@@ -74,6 +74,18 @@ &cpu0 {
 	cpu-supply = <&reg_dcdca>;
 };
 
+&cpu1 {
+	cpu-supply = <&reg_dcdca>;
+};
+
+&cpu2 {
+	cpu-supply = <&reg_dcdca>;
+};
+
+&cpu3 {
+	cpu-supply = <&reg_dcdca>;
+};
+
 &de {
 	status = "okay";
 };
-- 
2.47.3

