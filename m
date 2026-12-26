Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798274809;
	b=0FgPHL0pyjWAaXOEJBOHLBD/kEZuH2CgGKITktNMg7q4uThT49TxN3O29L1+/3Fva46q
	 pzdzlDLgiGkx7mVBH5yLG8pCxD+gERwL/krqbwZWDLVMs3Qrox1keArtnQhQyNhBx4ZGB
	 GQcSJ3IkGMkfn265NHVfLfyQas3w7lb04Bos70PTuUe97FblYBAWPMtG9WUJ+H4fyNNiw
	 0pPYpFDHLfCFlma5PNXvqWqZrXtcMSsHx4KwpjXsoKDn6WV37fwDrQvGfphCYRdybsAfd
	 KVh9LTaZXwKr0G8PAryB6+YNkwskuXbswaBBn3r+O0D2f859SQDryhT4l00y2H/s3Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798274809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
	b=XLqlh9VBGfE1RkbB5T8pcKHQ8R+kLuxw42BWJJvlCgbrwRjTMSyq8A7bhgfZvrRfNpgb
	 heH6aVlpVOlMR26Ge0X77vW0wQZRo/wY1bwvoVa+dF2pV6eay2ta+CpUnr3nHkHkvD9Kn
	 K0otAoIKcmepeNNLvK63yYN9QpikabX1c2O2E9yiO1jQeeBMcKxmX6Kdm2qzSMBfvts4h
	 NTvVzXTxg2dHukQEmPypTUjQ2+XRdFyJnYiPmD0wYljGAlTWfpqLlrYx6jk3QATrT+ij4
	 Pd5foyrttgmn2d0mHaOgqe1OvO4xfoeMMGhIBbCGgLUCj0AK/U3tEMpKUkp43JahaHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYqVaiSp;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBF4F606A33B
	for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 08:46:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBF4F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PYqVaiSp
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso3530751f8f.1
        for <linux-sunxi@lists.linux.dev>; Sat, 26 Dec 2026 00:46:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798274807; x=1798879607; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
        b=PYqVaiSpR2+o+1uFEsvJf+aDTfz57lzyifBmhzer1p3VeEaWacOsRWNmO3GSVvK8O5
         xQJGoi6/gr88F+oBRLqkeVPYejJ20vdzlZSoqzM9KxMxv4uzR7Z/33vx5wD7U0pCtfQj
         RdNpvs0glGEcsYTELao4s6qgOMyq8Bkn6ShGyu01OaUfObpgwhDOqPkUAJUOlmEruGxe
         mR1UwsI+utARHRrMEWfDn+CiZOpgGh1JccqpFs96fFued6nqcKqvBBQoYeeQPiVKWlrF
         41BSFcK91rBNOyPsam5hnhWSdk59h6i+eU7rC0CRbPB0fGLj9hCp3Zex0UpmogjqyvUC
         Jkjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798274807; x=1798879607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FjWXZ6nsc+ePzkjcss8H17/3m4FJGNe3P1q+HV3GEi8=;
        b=BXWJECsn/UKqnHkXSfw/aZ4H5FNl3ueavZhyidgwJUq+L7KQcRKdlmo/fPOzbkiQIJ
         c0gSVZdEBHX2LRBLziPK1BgPkg+uIBA4sHqz5InW4kMjkOV1Cr2SRNuRrzTBG7cq3rL4
         a4CdrnpOVcnBZpPm2btse8qPCy6EhJU8KJumCE8q/SJFjbXBy0dCHGLjLJtOwyostV8z
         oty3hYPNo5u3hqriFDNenXHl3NN8l0DBgAVRDFmLzou3vfoLoLhUrKxNG1zJNIr61abI
         cRsNBKPrxehrqKvdPvs15hrFjmvJdqHebO5fsfceAcjYJtFqylBUOJV0Cq0BtnvDg4sr
         jEJQ==
X-Forwarded-Encrypted: i=1; AL+hErGA7vluplUbBiWzWupP7NJpS2bdIZSW3UwDsCiPbq2PvkW8eVbZz0R6o6+Ih+8wh5X5kkiOGsf22iXHig==@lists.linux.dev
X-Gm-Message-State: AB4q+uF8noOFQ7zzsLgpuuEp5diq2lbHPjW/3CLs5a3AiSu7IC+Qvd+i
	S9yEujNBmE/ZETLQ0CRwu4B/6l9Jr5DtIDicVP8MGvQbg11P8fT5C6Ns
X-Gm-Gg: AZFdTZe4xCg4W/xEpg7+cWsKRG5qrpoIGFYxb91UwRYO/C8OGC2dUaQiTKKE5gG8fx3
	OIXU0ZQtlkU705l8UF9q7B/0m3BSZOUrjMgUn98eozpCsaW6IiUqoS1fgl2vwIjRpiWr8roLTj6
	3k4AgUsBx2XkseBkezaFzQCtlJzX838tCNfIkgHAkaUXZRSiMi3Dt7mgqd/GUqud3lS3BB+tJse
	tJsKSyiP1iPwcAHtFeB8vS/tm4Id3MK4hsUCd+HiL6g3lxkwCAyNRs+Ngicw13K0HxQVzm3j+/k
	8TKB1c6ENb2ZObxTu0rlkT4ryiz/e/VWlHIs0w9Y7Bdtfp2+/hCOmcFOLyasQV6jpE2bc27Hu49
	MLrnKWUPih0LdTnmtRXtbAKJzxAc88EuWjcvYAr3n5pxO7sN0uJ3Q9wRhjKCPzX208Uh86/k+IF
	GshyAhGdSC4tSorfvMtqff6Ph23AyuxlwTOyJ00UODMkfUiKGeXhpGzWZrVZdPrVY2EK6IchWej
	E3HxyYEBOC/74cVsbSFqdS4Juq5P90h5oF55WpJTI801/cZHSxDK6FV3ntshoNjV12vN86IiGB4
	GHxJcHzcxA7t3xK/nWRs7gWBNaUmWOCA/mE2xlk7fm0m35VmUBEGM7akoSbOzB0875+vmi28
X-Received: by 2002:a05:6000:4308:b0:4f0:29a4:e36f with SMTP id ffacd0b85a97d-4f029a4e3e4mr24853879f8f.1.1798274807152;
        Sat, 26 Dec 2026 00:46:47 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm43877926f8f.58.2026.12.26.00.46.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:46:46 -0800 (PST)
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
Subject: [PATCH v3 2/2] ARM: dts: allwinner: t113s: Add CPU OPP table
Date: Sat, 26 Dec 2026 09:46:39 +0100
Message-ID: <20261226084639.784618-3-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
References: <20261226084639.784618-1-angelo.compagnucci@gmail.com>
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
0.85 V to 0.99 V for it, 0.95 V typical. The T113-S3 boards in mainline
use a fixed 0.88 V regulator. So each OPP asks for the typical 0.95 V,
but accepts the whole datasheet range.

Only the 1104 MHz OPP needs at least 0.9 V, the lowest voltage tested
at that frequency. The boards at 0.88 V stop at 1008 MHz.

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

