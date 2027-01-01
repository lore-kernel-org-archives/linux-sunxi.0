Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763658;
	b=IzWo4twHvyDVQEKojRj6crepuBlWIl6mwiwawPrIq4bNQZXD411/WBA47+tXoiqK7/Tq
	 KdHyH9YszeBUH0M/IxJiCKvwLw4W8uIi4h+8mRAZd3xzXM7TZAm1VTSvzSBBQ1aeAiD4l
	 pYJuY3VXwa/qrwohtu7qSyBT6W5xcOsE3KSjVTWR8XLHa9LKJfN3DDTxXNiMJdW31Fqqo
	 XjX17US8GEjH1FViU2pBLYl/27pNE+aaidHqN15J6Kt08hVF8aycefn2BaybwgXovHUrD
	 hWSyX/qQoN8NnOMfIXWfCSEJwTmz74zILfjr3Qe7hPveq/y8ALx1R17hkW2QgHKP5kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763658;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ik99jDB+wvCH1RHhcC35n7m6gtl3Ar4gZ4uXFk98xmA=;
	b=KhNV1z7kgRUrRQBo1/Rt55HTFG9psgC4elO1j+C4Du0aJrnfg9F1PYha+E4hZTb2Ph/O
	 2FLSaR53LnaoDRh132g5PJBdGvH+41ipntpQWOLSnniK+rLTIsHwcVYfrpjm/4hl0CtJF
	 svc/taGjxaJiDKcNbPLyT07MMjhJXfilhrCisP4MbaFm1Kn0oJdbvLAtOt4Q5TBem1FdO
	 rah/ANlhE5/0xIOnhqnmI4ZUchgdhTuU+tPG1KcT2pY1daYQMPbofNrHeuSeoebI2LsCr
	 iPreCH42zix+s1vkUibu3Tc2hwZJzrXyuvm8pfpyyOwtDCy0kKrU7Rfy3gTZnwN5PsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAWxxT8Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21807606A31F
	for <linux-sunxi@lists.linux.dev>; Fri,  1 Jan 2027 00:34:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NAWxxT8Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 830241F000C4;
	Fri,  1 Jan 2027 00:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798763657;
	bh=Ik99jDB+wvCH1RHhcC35n7m6gtl3Ar4gZ4uXFk98xmA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NAWxxT8QqteF8t6gfp4dMsgX6Fxp+ZkfcXei5n1txWSKLNFO5Z5UpnioRW/0RF4Hj
	 vRrX6oMfN8dMHkZSUbuCYaX29/0Lm5XXJL2YDfwWX14LHUBVKu4NKea4u3dRWhoEBV
	 0m4LpmuTnN27s+wMrrHXxovwqfIQMPkBQdL0iZLKjXoGu632W52kXYF3+gfplWndt0
	 uV/6ZLSvb6UTeqnQ2M/hz0ajOvhwh8SweUWb/j+bRoSSZSJi4mFwHe9WDgWAn1n4+v
	 f6xyW0G+BlSEgGdL6ETr9sB0vlQG8nyIxLyOdQgrsivylhVJh0V44gRUJOyGqu+kdm
	 WFVWRq/XcnNxg==
Message-ID: <sashiko-outbox-294393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] media: rkvdec: hevc: don't index the DPB with a
 missing reference
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?T3JrdW4gRW1pbiBTYXLEsQ==?= <sariorkunemin@gmail.com>
Cc: linux-sunxi@lists.linux.dev, media-ci@linuxtv.org
In-Reply-To: <20270101-hevc-ref-idx-dpb-v1-2-4e0a5c5e8604@gmail.com>
References: <20270101-hevc-ref-idx-dpb-v1-0-4e0a5c5e8604@gmail.com>
 <20270101-hevc-ref-idx-dpb-v1-2-4e0a5c5e8604@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-sunxi@lists.linux.dev
List-Id: <linux-sunxi.lists.linux.dev>
List-Post: <mailto:linux-sunxi@lists.linux.dev>
List-Help: <mailto:linux-sunxi+help@lists.linux.dev>
List-Subscribe: <mailto:linux-sunxi+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:linux-sunxi+unsubscribe@lists.linux.dev>
List-Owner: <mailto:linux-sunxi+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Fri, 01 Jan 2027 00:34:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] media: rkvdec: out-of-range ref_idx truncated to 4 bits in
  assemble_sw_rps()
- [Low] media: rkvdec: commit message names assemble_hw_rps() not
  assemble_sw_rps()
--

commit 4a2593bacd79efb109b92f997d42f0d073a6a49d
Author: Orkun Emin Sar=C4=B1 <sariorkunemin@gmail.com>

media: rkvdec: hevc: don't index the DPB with a missing reference

This commit bounds-checks ref_idx_l0[] and ref_idx_l1[] before indexing
decode_params->dpb[] in assemble_sw_rps(), treating out-of-range indices
as short-term references without affecting lowdelay while still writing
the raw index to the RPS packet.

> assemble_hw_rps() uses each active ref_idx_l0[] and ref_idx_l1[] entry

[Severity: Low]
The modified function is assemble_sw_rps(), not assemble_hw_rps() (which
is a separate H.264 function in rkvdec-h264-common.c).

> diff --git a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c b/drive=
rs/media/platform/rockchip/rkvdec/rkvdec-hevc.c
> index 88e90c438eb9d..32eb6719f0af9 100644
> --- a/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
> +++ b/drivers/media/platform/rockchip/rkvdec/rkvdec-hevc.c
> @@ -338,26 +338,34 @@ static void assemble_sw_rps(struct rkvdec_ctx *ctx,
>  		memset(hw_ps, 0, sizeof(*hw_ps));
> =20
>  		for (i =3D 0; i < num_l0_refs; i++) {
> -			const struct v4l2_hevc_dpb_entry dpb_l0 =3D dpb[sl_params->ref_idx_l0=
[i]];
> -
> -			WRITE_RPS(!!(dpb_l0.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE),
> -				  REF_PIC_LONG_TERM_L0(i));
> -			WRITE_RPS(sl_params->ref_idx_l0[i], REF_PIC_IDX_L0(i));
> -
> -			if (dpb_l0.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
> -				lowdelay =3D 0;
> +			u8 idx =3D sl_params->ref_idx_l0[i];
> +			int is_long_term =3D 0;
> +
> +			/* Indexes past the DPB mark missing references. */
> +			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
> +				is_long_term =3D !!(dpb[idx].flags &
> +						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
> +				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
> +					lowdelay =3D 0;
> +			}
> +
> +			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L0(i));
> +			WRITE_RPS(idx, REF_PIC_IDX_L0(i));
>  		}
> =20
>  		for (i =3D 0; i < num_l1_refs; i++) {
> -			const struct v4l2_hevc_dpb_entry dpb_l1 =3D dpb[sl_params->ref_idx_l1=
[i]];
> -			int is_long_term =3D
> -				!!(dpb_l1.flags & V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
> +			u8 idx =3D sl_params->ref_idx_l1[i];
> +			int is_long_term =3D 0;
> =20
> -			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
> -			WRITE_RPS(sl_params->ref_idx_l1[i], REF_PIC_IDX_L1(i));
> +			if (idx < V4L2_HEVC_DPB_ENTRIES_NUM_MAX) {
> +				is_long_term =3D !!(dpb[idx].flags &
> +						  V4L2_HEVC_DPB_ENTRY_LONG_TERM_REFERENCE);
> +				if (dpb[idx].pic_order_cnt_val > sl_params->slice_pic_order_cnt)
> +					lowdelay =3D 0;
> +			}
> =20
> -			if (dpb_l1.pic_order_cnt_val > sl_params->slice_pic_order_cnt)
> -				lowdelay =3D 0;
> +			WRITE_RPS(is_long_term, REF_PIC_LONG_TERM_L1(i));
> +			WRITE_RPS(idx, REF_PIC_IDX_L1(i));

[Severity: Medium]
Can writing an out-of-range idx into REF_PIC_IDX_L0() and
REF_PIC_IDX_L1() cause the decoder to alias another reference slot or
DMA from address 0?

REF_PIC_IDX_L0() and REF_PIC_IDX_L1() are 4-bit fields, so
rkvdec_set_bw_field() truncates any idx >=3D 16 to idx & 0xf.  For a
missing reference such as 0xff, the hardware receives slot 15, but
config_registers() only populates regs->h26x.ref0_14_base[0..14] and
leaves regs->h26x.ref15_base zeroed, which can cause a DMA fault from
address 0.

For an out-of-range value like 0x10, software treats the reference as
missing while the hardware silently aliases valid DPB slot 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101-hevc-ref-i=
dx-dpb-v1-0-4e0a5c5e8604@gmail.com?part=3D2
