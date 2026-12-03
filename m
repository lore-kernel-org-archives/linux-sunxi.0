Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315103;
	b=jg18nMtP6F717wUiCMF4sUALBAfxpJqhgHj9bLEDmdpqkdWU3Ry3gRRLCh46jlCQEhrX
	 +JKnyX24z7EtfAwj1jJtNMqMsvw3oqCH9kzktQenH5EZeiL8hQ8ih/vZMzDsUoQ8wwXrP
	 IxWOskjy7eGQNAZB3Qj94ZBYp8h6aZAplmSjnuhor5y67i7/OY6huV4W2Uvndwi6qaETe
	 lB2Cx1JNqDj+xSXG3kh+BGH1ZNNsRDMZOOCVtS8HpuclcrjpzymbVPdkV5s2N9YpBDbmo
	 3i0r4kO44lH+VkhKtkodJXNVYW2S3nfmdubbx3QJE0ZMkApgKd3s9lkTfVHcBZf7Ayg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
	b=LBFkX8PsF0DdFZK3UZF8i+m/q3fGQXB7IPe3nVIPEUOXIsvde9ThyCrHTb++6USKt99e
	 Z2cjRBfGIOrhUSEeC8XmA5HpV5QOJhmyzTO8NpV95T1soI45/IxY5OGYh2AK5V2FKtMIV
	 cojk/RteE6Q9AxeG98pdmEt00YiAG+h2hSL0TPlKv58cerDqApq3fgY8p7DGN0s/hQPlx
	 G/3JYqPBlxyPzVO/Ln1zu19IMCjA4IX2xJ1SGDTyOXsAcgfZRSmFigyddBxvKDZhfJ59n
	 OCSCKUgZDcfP/Hgqrd/78ntm6T/64eWoCOf0gX+tq/gcCP5lBy+O3zm3+7hcVW7BC6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbIwK9p6;
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F2D606A32F
	for <linux-sunxi@lists.linux.dev>; Thu,  3 Dec 2026 16:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F2D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZbIwK9p6
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5eadef147ffso11122744e0c.3
        for <linux-sunxi@lists.linux.dev>; Thu, 03 Dec 2026 08:25:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796315101; x=1796919901; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
        b=ZbIwK9p639qPYDxuAwtJjYqGQdhMvOoz/c7sPmu7YSguNUW9Mgx8W2+LWpjmC3b8W+
         PwRr71vtAIUDxsFLygMLa7jYjmv/WGdQcPc6D55z4or7ZlCzj8vyLsCgmMWB9DLVxBgI
         hCaua5g6/xJJB1RByEqcisPT/juvvHUS0fbUSAYGXPXj3imBETeGkVrpDT8/4ts/1utG
         KzfD8kRRJa3KiHlJFVoX0Gh/5IOKjcmveDUtDImFe9eqoAmjtuOU9HNAPTAiDaAJWD/c
         Er+NlURqe9PUana4qQibBPbt9JedVDEAops9C+yVVUCTjVwCBBA3za5/hv6dDzXqnlkd
         Ewbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315101; x=1796919901;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zpqxs/FhvnPqTddpfWJduuC1QmSSIvdT4ZzWcB32FdE=;
        b=Odyc8iDt6zZVzWB+3wL78Kc4TjsA9aRm0SwnTIXE8u8amNTBcc7tY71wTADX2bIFVe
         6m6g6uLQCPIXOfun4BE7pgiuFs14yDWYNg2IdimL6x6fGSIh3DCqaNpHq0f5NWaTkaJG
         8BCOGnkvxiMf9p/J/PqT1ClzmJ0f6XFAosxAvMps6wtWAsPw1nFm4FPuqytS6fzeof/p
         VSujUgM30hjODiAIWIGx8ymRdJxf8KAol61eIGpEm02MRMfCXEdLciRiWRBhN4U8+Ald
         0MDfEw4t7B7PEbf6Vatgjx0duZUeVHooXVq1DG0bXf63GCFDwUFEHwPWJcPHVlK2jCiY
         jc6g==
X-Forwarded-Encrypted: i=1; AL+hErEr0Evb7XFbnDAjgGtSRjkVTyXnzQLXxSw/GOB2qcWLNJ2qv/32lz2yWPLt7MART/lHgnRAGZDbOOztKg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/O9QWsKBtJ5QgtqL15+EQQYYSCRLo06Q3nWO8xt7/NtgtUk/b4
	vZ5AQ5D1IAg2YyRGgWVex09nWkdZpivddpYUtWqsOPctinfoXq+AmHZm
X-Gm-Gg: AZFdTZeWUkO+0WVfJ2yIBUhGj8bBzW3Hklfrs4dhNECzIOizQ1jQoBFyUmX/jLRC3oI
	2wPHEtETbLqTvZduqh0cR5pJTKvOy/NP/ZqSwdAS850zXoYGmTsfkT1ykaudEj+aB9PtkiG9K4F
	ukWPwjVvYwvJD7RYm93tXS7ftDWe55KclE4Yuc5l4Q1HKhYFWFJuNuAqmmZnq6WVmhEXvk3E/Hp
	EZsn6XNRK78xAfUFHO+NRlRwjLls7Nzx0/5frLoAJ3LFI9T2TJLoe38txnJRNCwzePagjlMmnqi
	1959YMHpygfqmx4RDmLV9E0Hxf7KePE1Hm0ho+TJlQsCGUt/DF8js2UHNMfEAeeA4kWCKf6QLlv
	hyfy+ihHqvKmG3ju5Qrn+WoI0ccGnoWM8BClgFy8AYajUtZbIhr6ROfzX+wvECagceyQiCbWlyK
	k4wnica7p+bFehYsTzY168Df7sA8W1nYFpMJ30jb1H+ivA/psnbPqEc7ANGJEDtHxRQeSjM2ixl
	dH4OF7deYfaIuijRMI8+3UxqXdRbZ1d94SwvojtI6PF8aV9uPxGC22jTCxkv0f6blSxXrxL5LXl
	VWDd2EhnkPCCQiWLARTJCbaU4veSWHOVu2fD8Fxal0zafWAT5DURJOptzOL6C6OrmtKtgoNv51I
	t05Iy
X-Received: by 2002:a05:6122:d9e:b0:5f0:1733:a93e with SMTP id 71dfb90a1353d-5f01733b1d3mr1046910e0c.23.1796315101372;
        Thu, 03 Dec 2026 08:25:01 -0800 (PST)
Received: from AMD.home.internal (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5eff2c9b4c5sm10287193e0c.10.2026.12.03.08.24.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:25:01 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org
Cc: Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v7 1/5] dt-bindings: arm: sunxi: document Radxa Cubie A7A, A7S and A7Z
Date: Thu,  3 Dec 2026 11:24:58 -0500
Message-ID: <20261203-a733-cubie-a7s-dt-v7-1@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com>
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

The Radxa Cubie A7A, A7S and A7Z are single board computers based on
the Allwinner A733 SoC.

Add their board compatibles to the Allwinner platform binding.

Link: https://lore.kernel.org/r/20261111134919.90264-2-vinicius.eduardo.pedrosa@gmail.com
Co-developed-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
Signed-off-by: Enzo Adriano <enzo.adriano.code@gmail.com>
---
Changes in v7:
- Use one items list with an enum for the three boards, as requested.
- Rewrite the commit message without the vendor link and add Andre's
  Reviewed-by, which was conditional on that.

 Documentation/devicetree/bindings/arm/sunxi.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/sunxi.yaml b/Documentation/devicetree/bindings/arm/sunxi.yaml
index 7da84e2de748..cd97a0886dee 100644
--- a/Documentation/devicetree/bindings/arm/sunxi.yaml
+++ b/Documentation/devicetree/bindings/arm/sunxi.yaml
@@ -857,6 +857,14 @@ properties:
           - const: radxa,cubie-a5e
           - const: allwinner,sun55i-a527
 
+      - description: Radxa Cubie A7A, A7S and A7Z
+        items:
+          - enum:
+              - radxa,cubie-a7a
+              - radxa,cubie-a7s
+              - radxa,cubie-a7z
+          - const: allwinner,sun60i-a733
+
       - description: Remix Mini PC
         items:
           - const: jide,remix-mini-pc
-- 
2.53.0

