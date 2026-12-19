Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797700226;
	b=O0j9EsSblW+m8klHi7fGkeC5hDG+VxL0BOQK/GkqAwKAGvKVO5DHkqhbYsz3sVFOr4HL
	 D01alEp2C3ZtGM0p95AAPENCVYsQXbbY753uVLwxa7odGDe5++bLCUkRP/9yjRBf4GZUE
	 Q28pxQqvDY97AEr4btHrLJWiUfXW5mufPQfa7VguCNnuuRDaT+OhybaMm8S1IOAkTkVkI
	 lZrZ6lIr/x11Cdi9yS5FrmaivHh3K/V8hop7U5kwUFwG1YitQMGIkKa7TcWhHigk+GouT
	 xp4Fcbf/9YvZELlVlPwMGG9uRAyH9WJfViA5tvUq72VZ15RZHZ7kiaL4TrIdcKab83A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797700226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
	b=acofg1Er/y+5qkXw824Jn5cTU3/OM557J8/2HeCPEjeMaDppa5apXnIlNV21oKrZsopC
	 z3ivbbXYUv1o5i1RG0woWISjHtZq4b3XvCxPY6uCxCjyZRgQO6BiZQmBBvm2mg3+E5lp/
	 yergQW2PvlHxIpqozg6HKh9tIAa2O4KfjXWSHxhotAuu28tWRq0DbDUYcuOz7zRoA4Axx
	 z44zI6TGN3hkQ8Ql4p172vf8W7i4st3lAtgjQNiiJn5WlnlHaNHbggd7GarCSeqH+2wS4
	 8gkEKdyspNKh0PSMn203rfF7ydLO96WVZh3JEIeo+u1HvcLsdYnJ+fvUtViy6f5ozLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elXVhfI0;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648A9606A33E
	for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 17:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 648A9606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elXVhfI0
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso1893153f8f.2
        for <linux-sunxi@lists.linux.dev>; Sat, 19 Dec 2026 09:10:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797700225; x=1798305025; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=elXVhfI0YRjQXoaCpdaOyZikZOBdgA+B+xu2zt1GS+B9t8L/dMSqvd7Nt8GsMXicT3
         EDoDQY2HybO/NCjEuK/wEFgd2IanwU4+J3k3zXSYgPzKPbQSo9AgrNx/aP/A5JSS8ey0
         xDFnfTHt7xGRQAItW31loBBwIyLDgKbj3gnxJ+HCJsDOZzmNzl8XlCIlvS3eJxGj5x+R
         lo1nI1dPnoZJsHZdLj76WhPLVYlmZERjHuadWEot0gGGkpNQfv0qzW/Jp3VnDjsWLyGp
         iBnvZT/Mqo7ko73Z9pJ1vA4UWWk5g7Cn99UvFb8wMouwWH5It8oZPUthJD8kVvLVvzwv
         c+vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797700225; x=1798305025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=swwTy2S9zexZNVfNqQpLJIi8e08WXcGvD0JSNLQjeRE=;
        b=cBf0Vgb647FpK3yMxxIh1GWdOHOEF/Z19XFMioQSJDqP0ZGo1rvRhIEZZmVWBTj8VF
         xv4yZxKwmizvWzwXJFmqRP9UX0WP92/qRykYLIA3NeNJCSArvBHcOjg0+yVzOxsd+y8B
         x7DLQAvJssWHydRuuVz0pw2TuGu1g+LiODQFmMr1iWxHREyNUOMsAhetV7NMXvldo1EN
         BqoX4BnpkhXLIziwa0fNVDcf9sleTr3WQcIBhNRxw3gdJIBUXXxhz2RY8Fv605JcJEJ8
         w4cKzB3x5y02RreAO+/eZJpiAwBueg5xQlHFI8DiqEF8cbSEjWlf6tIBYK9JqO6F6do1
         1XKQ==
X-Forwarded-Encrypted: i=1; AL+hErGO8Th9bikAzMq1IZ5ahzSqJ3xJy63qufJCdWTFA6CZKOPI8eQrX+QHyKnZVZwc9f+ItWCTG1ZXx+AIaw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHV5bZXbKcguAa1/NM1iaBWoVLgijlw1klQEFPkiodJmbznwKFt
	6oYPQF8dbwS+1MfhnOAd82ZoBa7UXQYgS4h70oR6ezC1eCi/GPiXjoR0
X-Gm-Gg: AZFdTZc5rfHTZrrq0uX2wdrGDGRBn7woiItX3BQMSLhPuc3EN4EFTfjH8ktSyguaSl5
	p+3M4SnbNhsp7BmctcVqkHpzGk6qrA+6N37v3lFhiQjxuSlOvwiTc2aSTjR9WWI9CxJ0UT23eMO
	rgUjt0MDV9zEmxP2g8KuGoZvzvbbDydZeRwwluNrZLBUNoHol75KWfBxJY79KWezPxTkd9cCKKg
	2j+HL+Ob5jT2HcnvBUwC0M+R6KgXqDB/KcoStXng19F6rz5pjrZ/nlx6O2hnuYUqkPRED9vrBMg
	1CsDhzfQq2Te+czyaHbNZkXgIuqUix/yjcZoVhaptoiAMrSqhgDUvQbm/AQvJPi3AiPeuIoXvSU
	1YtNAvvTqPioM450Myg8gthBAeo49OfDWzEZKj5YXe8DHDsQ99YHjZ6CnDC6VtzEg/uKKV2pQ0H
	QqcOSQvZVP4qW/llshz6jdRBBjbQtZz7bARtICtzvUuXEsoQxFgkOhlj1B1y2vbJgga7NLS5vKI
	rjE1waS0RzSnYBD3K39akXQWxZMPWaNXHiOzwILP+wE0IisOrIJduXxAZIT+JmzpN+UKyi53I/e
	MMNklGpJ3Wwfm6n/cO5HBs20s6fOgbroQCT7CdYsUZk5jl+bJBVeainCXwGSX5ESDDfWDRWX
X-Received: by 2002:a05:6000:25c1:b0:4a6:7781:b064 with SMTP id ffacd0b85a97d-4eee1ccc6femr3581875f8f.31.1797700224642;
        Sat, 19 Dec 2026 09:10:24 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419895sm4523365f8f.22.2026.12.19.09.10.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:10:23 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Michal Piekos <michal.piekos@mmpsystems.pl>,
	Alex Studer <alex@studer.dev>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH v2 2/2] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Sat, 19 Dec 2026 18:10:15 +0100
Message-ID: <20261219171015.1332043-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
References: <20261219171015.1332043-1-angelo.compagnucci@gmail.com>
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

