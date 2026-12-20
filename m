Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=82.195.75.108
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797808283;
	b=DLSZnD41dD+jbKZwjgUyzl9mqMDd8u3NRg/tFE4JuZoV4mRw//SdZv7mWxUWNL8/DXmQ
	 9UJbrSCjJaOENqpTujfEpw6x4YjGgMuei6jcyZ1PCvaJUtDQZtnUUsBmhQtG+x8dyoDoJ
	 J0fsfjCzQncPwNQtc7ZyIbzXzvC0udFg0Iv79PNXb6qmDXGPjNBfve5i7qVEt9bQBVIQm
	 2jL6Z8z9ww+qJ1LuD4gaPlT4qvTX0V7VTDMZ2glXnW8rcDzrlfuCp4iA6sCmpwb1737NR
	 aWvjJ6jRMXD9Tf+xuDiM9Gm7UgL1rRDvZpsXuQ62wXp8zDkWa/W7SSL1MlOtryTzB3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797808283;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Debian-User;
	bh=LyQJGl2Fm2ObMWDVQk7Y41ckac3hcitFrf7Zk/1LAiw=;
	b=xq4viSw9Ufj1cU6iXVdKRnFEHn7tLgeMY1IdsSHHebl89PRUtyXxFplUib58YUbf+ZUk
	 4HJI7bYVMCeorcgfez5lrQMHY909htgimFvwHPjDPb//LJLzbeRjYWGGMK5CMnKDTETMn
	 qnqkwWnOOjbN7tBMggQFJeEbJqK8/bg7TGHcQKceu9PL8EsopcEdFsrtZlMFsdbhAEceq
	 tAytYJGkx51dlW4lh1eY3PjMma4AkdfUumYDKk0YWvmTtxLHclpfXFCHsynZf2YDJePm4
	 dwHuzPRZieBhz3dzTlbwr5w91JMznicmR8+WQ2hvGNwI8aWEbqvjqU2LPQe8RizSZpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=debian.org;
	spf=pass smtp.mailfrom=debian.org;
	dkim=pass header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=vtkgRCFt;
	arc=none smtp.remote-ip=82.195.75.108
Received: from stravinsky.debian.org (stravinsky.debian.org [82.195.75.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 793A1606A31A;
	Sun, 20 Dec 2026 23:11:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 793A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=debian.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=debian.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=vtkgRCFt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=LyQJGl2Fm2ObMWDVQk7Y41ckac3hcitFrf7Zk/1LAiw=; b=vtkgRCFtz/h3lITAnPOARl5If6
	h6LhZqXwBQDSR1KjQFuIhtquA6YhHn1oCQQyjeNpts+M8OlsBn66PbNKaQrlUOIa2/xFsShURnuh4
	ysK6I+Ya3NRGMLGJfnhX0Vv2i7uZRW4cPzq/kmsSkA2+KgcUs39cZI/bOpXiCppcL1imZkfiPPUfS
	E55WPTJaMux/77H2gr/26qY3UCHX/IN7H+NS8ixzENMfXOD/CG7SDfe7TYBYAtvCE2jeSh5/qLOPX
	nmnH/BgddTVIeoFZV8cFfgngF98dU2W0BRecM+TjOczDHpCKh+nblClsQzmv0mPZ18WHhFz6OS3yd
	SDBRlVfQ==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <bage@debian.org>)
	id 1xfQ3f-000J2T-22;
	Sun, 20 Dec 2026 23:11:15 +0000
From: Bastian Germann <bage@debian.org>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Bastian Germann <bage@debian.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev
Subject: [PATCH] arm64: dts: allwinner: a64: enable HDMI output on Pinebook
Date: Mon, 21 Dec 2026 00:11:03 +0100
Message-ID: <20261220231107.29000-1-bage@debian.org>
X-Mailer: git-send-email 2.47.3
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
X-Debian-User: bage

The Pinebook has a mini HDMI port connected to the SoC's HDMI output,
but it is not wired up in the device tree. As a result, once Linux
takes over from the bootloader the DRM driver does not probe the HDMI
pipeline and the connected display goes dark.

Describe the connector and enable the HDMI controller, using the
vcc-hdmi rail (DLDO1) as supply. The internal eDP panel keeps using
the separate mixer0 -> tcon0 pipeline, so both can work at the same
time, as on other A64 boards such as the PineTab.

Signed-off-by: Bastian Germann <bage@debian.org>
---
 .../dts/allwinner/sun50i-a64-pinebook.dts     | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts b/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts
index 86d44349e095..6a9f2c4f9643 100644
--- a/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts
+++ b/arch/arm64/boot/dts/allwinner/sun50i-a64-pinebook.dts
@@ -35,6 +35,17 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	hdmi-connector {
+		compatible = "hdmi-connector";
+		type = "c";
+
+		port {
+			hdmi_con_in: endpoint {
+				remote-endpoint = <&hdmi_out_con>;
+			};
+		};
+	};
+
 	gpio-keys {
 		compatible = "gpio-keys";
 
@@ -134,6 +145,17 @@ &ehci1 {
 	status = "okay";
 };
 
+&hdmi {
+	hvcc-supply = <&reg_dldo1>;
+	status = "okay";
+};
+
+&hdmi_out {
+	hdmi_out_con: endpoint {
+		remote-endpoint = <&hdmi_con_in>;
+	};
+};
+
 &mixer0 {
 	status = "okay";
 };
-- 
2.47.3

