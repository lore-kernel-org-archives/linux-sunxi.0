Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797623368;
	b=FI9/cqBjY0QmxYoVMNTk2yiQQmVwccQ7+e7jg4kz513fHAfDQX6a9rK+rPHgOzLGh1oa
	 0wBth0Iu879ZLat8u+mi1WTVeen0AxOThuRlv9jHiepO58xDMZNqZJRPFJLD5wdFGkFP3
	 8T1xQGfYdFsBVc0q67ZncQXCeO5+nDFpliQ0+zyMIwbgBIWF/tJKsfPfJIGZtFVVGFzhc
	 uR8tVe527fFXaGolcMrzQT28Ulwtjz/aojPBH3H7nLL2+UGxCy5ZkV/Wi11noBIA8lFlJ
	 5ciEhNKlpq+RLavWj8xeU4ZTOmvgVRLEt2Hla+SVrTUO2qT44IbgBa51mjzW0YVf6tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797623368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
	b=b4RdZwcOXDIHCt3aYCkH1qorQDytplyPYHozBgWAEfbC7qUByxI0n7AQeF8VaBJ97fe8
	 biIX1eQZYtvCY3pfiRl5Z8yHT1WuYpgvhFo4VDIXP7RBMejfErDXCueCPkpDRzTp/XO8J
	 2vfIDHjXRfSp9vDaCxn2AOpP/SaIGv7sJecw5pMCQdHwehKPKwN7grvHHYPCCqCuWBHKq
	 N/yshg9UbNK3f3cc961ZKAD/CvS+aApzyFa2K3e3y0mWGB9DwMEY0Np34B5OotH9pO946
	 ZwxvQ7cw0AqWcWnkK948o5z0hd2Wq89o4ZpMiN2atLF4/fnV8m14phYnmS6el7kCqbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lcmoZgsk;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23034606A33B
	for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 19:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23034606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lcmoZgsk
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so7226055e9.1
        for <linux-sunxi@lists.linux.dev>; Fri, 18 Dec 2026 11:49:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797623366; x=1798228166; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=lcmoZgsknLDWsLW4xhSSSkdX+f7YISdGNMZvOSFeATSsYEwi0r6uvH+4R3DtGLjf0j
         BriDj8Ow6RJMRWfPwbtwkA0Da3Gff4cT1l0VzniejJ7BgHAqKBy4nQhS0+YhqtwDPq1k
         MQmKq99Vhcr+RB/691J0CE6K2SVP9vQbMXtGMlORAkpADX4qnw1Slv1BVLXGM9eNG4If
         34EmJy7jvLNdicy0UfMpW+kehs7fOhDVFeedMiVPyY1TeB00cYHgg46Gr0KdQiAsSMEI
         IdllqcLphdUvy1Xct0HakdQ2SRT5RmK6zCEmhod4MPUs0qCyyLNTBbpnvP8QzQ0gPm+G
         TKGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797623366; x=1798228166;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=CC2BcqDi8ZJFuEKDkU0yL0Prh7JEFmSL061jR1rP5XYWifo1hDn4AARWBvjahgIo4Y
         95r3RfeQY9CA8fAS3VXg3h0qvjy2taNArJ33LweNbAXtt4Mn6LPc1jupcJJwuUO4lVT+
         oXL+USOKFiuY20NcQpqkghhQ6H3FjYOItADD+a/9Jn4HkC8cabZRV8ElJC/6yI/odNF3
         Ic2UnGT7nn+2Q2oOT6vNZ/6ZrQW8C8BkXGGhT1aTr9JwhJ409mc5zO0aHOMhIKsqVLaS
         kQMm/jMO1TIuSKXLfB9QTXh90cX5t8L6yKvpcC676GXeujCWkojxGYwKu/WyKC7X8e5B
         wRTw==
X-Forwarded-Encrypted: i=1; AL+hErFwwXFyrS1i4nWNhLuuFK6+YDob3MIf9GvkJTJxtEVhYI7m2rtUVS6JSnolk4tNoseAdErgW/N+hwb0HA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGNh+SSTXEJUQQ5EewSJjsiCovGwvbCYxlPmin7TNTIaQDkAnF3
	VxwFP1zDcQFwb6q14rgzhJJOy1YFv0R2cZ/2cxY2EBb84N5Ov+T10HIx
X-Gm-Gg: AZFdTZcud4GZEDh/1YI2rC6DG/+x/AGQMzLbZ1BjcspXrt0Dcgt9G9Eo9fdFIuiXdPC
	BUGF8PnHGiPmljOF16c8XFA/6of/YKJkbjT1cHmas/r4jdUJx8FT4JuytJudLylHNSwIzxLD/gB
	3DDeizjKpN3q5GzfHXeKgC84gI+ICXqbU2yRWZXZHueZLS4tc4CUQL9CX2o1ZyP4KIPIraQ8DmB
	HtNlYnwzTHiVWQGTK1x49rVvop12/56Wjhi9/SShazjojx3NjgJlxl39/vu/VnVc8GFYd3XcA72
	rzDCJylHPjmttd30T5ZOOMAOOnXcGEt+dalPW5F7MMwzeReKqA72zAcj7/Mn47EuXSYrZC3uhi+
	pTSutpt7wmy+LTzlVU8mmRWthVGQD4sChj5yi3n4mYx9exYvRJLgSv/G4n+sCoEZSN4sIMzwmtv
	+E7yvq7CHezpBtQTZ2QI9f/ESvntxRar4j4NSF8vRH9+4SSl9xRlWL9RtzOCFvoJ/Ilbue2iupZ
	xeW6IyWJ2XcEHamCOj1u3sXyHomH8hM6pK97sEIlMfPs/GUJmrRpLnvNozu/K9n5nSPt6K51XWX
	e5mNvW8phJbqpkMZ+PMnSPO4CBvRhgtAgPmMxC1raK6EZkkWzMLW+FZUer6NadS+XXHdxfWX
X-Received: by 2002:a05:600c:45c3:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bdaddcd571mr21678215e9.2.1797623366312;
        Fri, 18 Dec 2026 11:49:26 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm17418485e9.0.2026.12.18.11.49.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 11:49:25 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Fri, 18 Dec 2026 20:49:23 +0100
Message-ID: <20261218194924.2943690-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The T113-S3 dtsi has CPU cooling maps but no OPP table. So cpufreq
does not run, and the thermal zone has nothing to throttle.

Add an OPP table from 480 MHz to 1104 MHz.

The table stops at 1104 MHz:

- The datasheet gives no maximum CPU frequency.
- U-Boot already runs the CPU at 1008 MHz on all T113 boards.
- 1104 MHz is the highest frequency tested: 1 hour of load on
  both cores at a fixed 0.9 V, with no errors.
- 1200 MHz is not stable at 0.9 V: the same test gives data
  errors.

VDD-CORE also supplies the rest of the SoC. The datasheet gives
0.85 V to 0.99 V for it, 0.95 V typical. Boards in mainline use a
fixed 0.88 V or 0.9 V regulator. So each OPP asks for the typical
0.95 V, but accepts the whole datasheet range. Only the 1104 MHz OPP
needs at least 0.9 V, the lowest voltage tested at that frequency.

Tested on a T113-S3 board only.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
 arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)

diff --git a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
index 3ca0897353bec..766c1b4557dd9 100644
--- a/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
+++ b/arch/arm/boot/dts/allwinner/sun8i-t113s.dtsi
@@ -21,6 +21,7 @@ cpu0: cpu@0 {
 			reg = <0>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 
@@ -30,10 +31,46 @@ cpu1: cpu@1 {
 			reg = <1>;
 			clocks = <&ccu CLK_CPUX>;
 			clock-names = "cpu";
+			operating-points-v2 = <&cpu_opp_table>;
 			#cooling-cells = <2>;
 		};
 	};
 
+	cpu_opp_table: opp-table-cpu {
+		compatible = "operating-points-v2";
+		opp-shared;
+
+		opp-480000000 {
+			opp-hz = /bits/ 64 <480000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-720000000 {
+			opp-hz = /bits/ 64 <720000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-912000000 {
+			opp-hz = /bits/ 64 <912000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1008000000 {
+			opp-hz = /bits/ 64 <1008000000>;
+			opp-microvolt = <950000 850000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+
+		opp-1104000000 {
+			opp-hz = /bits/ 64 <1104000000>;
+			opp-microvolt = <950000 900000 990000>;
+			clock-latency-ns = <244144>; /* 8 32k periods */
+		};
+	};
+
 	gic: interrupt-controller@1c81000 {
 		compatible = "arm,gic-400";
 		reg = <0x03021000 0x1000>,
-- 
2.53.0

