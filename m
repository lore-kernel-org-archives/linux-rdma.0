Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796791445;
	b=eUbdB8Mw0NlnMIfQovJk/Df4UUKZppFE/8VA9Tzunr2w0j4KeHBHoFGxbPsvGFd1Mv4d
	 ffL4VQ9Iieg01l8DIhW/MxRWyPqYlxMH/Jyk7jBn6VGeS6rRdcGt5UahiJzzqWMpSF2Xm
	 eMDNjONYBGky3hm/5tDZ+RRhTnNH66HvictNA/vbqZnmODX3Bq8l0OrSHfsClWwXMRLWg
	 P2nDJKDgSdhIcU+hWz2pMM33YkW2LCwiEHx4xlsmdI3Vd1ayGJgVappfVrF7R9VAw10XY
	 2xVCHwHBf46iyk+6IA21HhkLCIK7OC0PMO21rmZjrZS6stWqiSx/2+HwWHzSwZmyvwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791445;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
	b=vvyUA9sEosLaxTTpEYzkcPQDJZ51Sf8ZyprJHgTFQnui9CwC3NsWJHH/aSwPWRcXBijE
	 cf9GuLfrFBw+ybLUM+GpYLRchxqb+Y2I8Cd3o5tNlhwtkC2g2zB8KZ8XKXP6DQxJKS5wr
	 0AcEMRu20e/8jmaNi0H+Ps2K20NSAs1ApSe8IEIhV43rPamYVz31nCl338F3FxZ/C2OJo
	 S/82gsBQJx8sT1tuhI3OyqVoFB2zkOe+E9MtzuARDkSWHSCdmOgCsR2E1u+ZvdPv0Ij2G
	 JJN3cx7aQ5QR4GDPf6pMZdBtX9OvHPxkBSsmBPFwT5qcavS8TsprZ1Jb5OtBCBpSR6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu2k56JG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC1BA606A320
	for <linux-rdma@vger.kernel.org>; Wed,  9 Dec 2026 04:44:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC1BA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yu2k56JG
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso2806945e9.0
        for <linux-rdma@vger.kernel.org>; Tue, 08 Dec 2026 20:44:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796791443; cv=none;
        d=google.com; s=arc-20260327;
        b=RnP8BES/ZaWuVCdCD92isycytypUEDyvXpTcKmhUtctagNffqZYWPHw96S3quI4HGS
         H5F/IhKgg+xxgIQk16l1GYO/5CGIRPZ7iFhdJKUGl6YoL6OeeJnbzCq3N21hNhqEH2O7
         Y6Mo9IA32CkShaLu9FaRgL0APWYC+Nx1bkc5A23ME9bxUKDra8kdB1pg7KuLWMbb1a2m
         CPTc0PA3ocby4JGiZQLuoIk1+Mi6lhyeKlq3DPvTMg3i6f/SimDVMnYD0xx3BGCIQTuT
         E3G4UwAVsVBXqwoIRabqxfmrfoRagQL4FWQL6o+DstzsgQ3WYA2kR365PKgK4djK5YnT
         74hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        fh=jNIjMIdutjnMlE3QWZ/ijaZVLXcUDEEnWBtyWmD9Ckc=;
        b=K/7YL4lCpe04v5/jhwGxXeDa+Xbl6sQJlu7/EkFXjMVe6cB7CdiwjL6RqvELzscJXV
         LyNUaxXQg47SvtbhLGYtMEF/wwmjMXmipOFYOUlvOyE7eqMe9UaTdjepHQm70x6utMTL
         FT3SvqX+bRWO3aaY4+GBoGM4MJQv0bagm3XTwgJzmhhAFQOCAPwA8mpxItAS2LFe0EQx
         6oTEZbXnUvgEaZFhKJP6h4hc95o8BCWONm00nV5EV/A6NSmghl7/g0yboCfhut/lMmO9
         +9LiWxIJpK6JDaXLPBdhcVmH1fiRwKj16By5OIkxydfhvlkFqdSgM9zHiQMWv4tyiBiB
         aBqQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791443; x=1797396243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        b=yu2k56JGhf14ILfYY8fnZpucNFBIpAJOV98W3rKUcMDxjyHHuygtiyfuuIzBvmlL9e
         hQiWtt/ZnW8Wv/vY02u4NRLcwsR+zHusfIvJOEvUIs5vsnYb+Bi1vc70OzYmgYzX86IB
         AHFqO94jKM5MoQ44YLuDj+gz36Mo7hGMuxLf0l4NQrC7AYBfiOOk4bcGI/qB3PFHl7aj
         U7a9Fq96kNKd7Iu9DMd6viHGSIz8h9kGW8alRCQMFSrwP9Vz9IOJVKSJxa+WoRbjgfxn
         mZPvX1yyvduayBPihezhVrgyvhd+0O9tqnBRxme7miRNqGwqvNjHzo0n4JfgDImcXklt
         cCHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791443; x=1797396243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Egr6gvMVg2TMFb+PDLoJEGFDIsJVN08RBHCRqeJJ8Ho=;
        b=F5oK6nSJXmpwJY7U+9U8yYX6hU2GnKGxYLnB8iKEwP7nIFw0wB7kMSJibBwyGteIVy
         ibYBiekjFrNAjT5QTk93IYSHRghsYiFX24qT50H1qDuh6rfbdvhDQgA/2ouq617/Y97Y
         6+lnLgYPMr/7lrKdoVIbIQpVY2Y/AtcFBkzd7UjYLKoNjgfedninqNI4oHwVXGa/ml+C
         WQAKwnz/H9w/BwyRVzHEPY16uG9iSfWKYyeZ+2PLJ5GTP3NAAWiWrz0znnydRpF325Rn
         vygyeneNWIYyqBEDqtY4HaVKYql/a3YUbshonwPB46orp3/DwNMy68lB3rs3fAdVrQRK
         NKbQ==
X-Forwarded-Encrypted: i=1; AL+hErH1vsymgxoFofOVCUMYT+lfsRU+6H5IhCYG7ta87lKlITFmIYsYJgvDF8Z2KqrSAxCg657NkNTvHe+P@vger.kernel.org
X-Gm-Message-State: APuU4Z/7JRr7iJKT6g80jpC7P8/jHHmXv3Djb8D2QfumqWse4A3eL9Va
	DmY2vFKMAV1qo8/GLvPHwsslHaE+0EvV98XeeppntZsxwW6xS80DO9erIeEOoHZGIcdyx3qUnBV
	9Sm1LPU5lQYaz+hvVve6crVQXPUB7RVQ=
X-Gm-Gg: AZFdTZf32p6gjXGbBd1BMvhhbQSa2FA90xUaqZya6Fnxzz1xwFLLcnJx4jhB8p345bB
	HY6gVWvxW7SZ/fnPhFu5lxAQGfwkC8eC3XLkQGoB6z+V+RD4B9dIVBqfUdsJ0w+0dubK0p60pen
	ut9auouso2bCS51HMbudQHc555hP4LpYPe7zssSOq6ndVRxbagB+g2uGDzYcTe+zI1C68nybH2X
	YDXD3pfRd6IzTAmToI5B0KDyB9a3wx9YkXXidpqxP39m+JebYfbOPlRrDForswlE+o2HLPUVeH0
	PnLGFvrUWqABc0jXg633VA5WkJq0TsRXuYDjbBlndMnKlTAYGlPYvkKW3SlutdGC6wIAto3zkyy
	t7B1CFlocr8ukkkJ9npm9QAan6cZv+PAhxUnrToEhsPO2wy0dThj0XnOP9vCT5d6J4NERBzmvDt
	9y+lI8lJQ3iHCsjeU=
X-Received: by 2002:a05:600c:6744:b0:4bb:6118:4c9a with SMTP id
 5b1f17b1804b1-4bc0ed519eemr30445855e9.30.1796791443173; Tue, 08 Dec 2026
 20:44:03 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-smc-mr-v2-1-84586876eece@gmail.com> <axdfpWyD42Yokxxp@linux.alibaba.com>
In-Reply-To: <axdfpWyD42Yokxxp@linux.alibaba.com>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 9 Dec 2026 12:43:50 +0800
X-Gm-Features: Aa3M54rJ0HG_CG6zAYwr_lSPPLe76CF2_u3LpZSAl3rFWPDynfU-2znJaB_XUk4
Message-ID: <CA+X8SdhL3kjYtv0DBva8rhdp7qS5D-f4mVxg8n8BHHfgqoG==w@mail.gmail.com>
Subject: Re: [PATCH net v2] net/smc: deregister the MR when SG mapping fails
To: dust.li@linux.alibaba.com
Cc: alibuda@linux.alibaba.com, sidraya@linux.ibm.com, mjambigi@linux.ibm.com, 
	pabeni@redhat.com, linux-s390@vger.kernel.org, tonylu@linux.alibaba.com, 
	kuba@kernel.org, vulab@iscas.ac.cn, willemb@google.com, horms@kernel.org, 
	edumazet@kernel.org, netdev@vger.kernel.org, guwen@linux.alibaba.com, 
	linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026, Dust Li wrote:
  > I took another look at this. Since SMC requires full mapping rather
  > than partial mapping, I think smc_ib_map_mr_sg() should clean up /
  > unmap on partial success, similar to smc_ib_buf_map_sg() [1].

  Thanks for looking again. ib_map_mr_sg() has no unmap counterpart, so
  a partial MR mapping leaves nothing behind by itself. The resource that
  leaks is the MR from ib_alloc_mr() in smc_ib_get_memory_region().

  How about this for v3: smc_ib_map_mr_sg() checks for a full mapping
  itself and returns 0 or -EINVAL, like smc_ib_buf_map_sg() after
  Mahanta's patch, and smc_ib_get_memory_region() deregisters the MR it
  allocated when that fails. Would that work for you?

  Thanks,
  Suyuan

Dust Li <dust.li@linux.alibaba.com> =E4=BA=8E2026=E5=B9=B412=E6=9C=888=E6=
=97=A5=E5=91=A8=E4=BA=8C 09:38=E5=86=99=E9=81=93=EF=BC=9A
>
> On 2026-12-07 15:35:27, Suyuan Wang via B4 Relay wrote:
> >From: Wentao Liang <vulab@iscas.ac.cn>
> >
> >When smc_ib_map_mr_sg() maps fewer entries than the SG table holds,
> >smc_ib_get_memory_region() returns -EINVAL with the memory region
> >still allocated and its pointer left in buf_slot->mr[link_idx].
> >The caller only undoes the DMA mapping and frees the SG table, and
> >because buf_desc->is_map_ib[] is set only after this function
> >succeeds, smcr_buf_unmap_link() later skips the buffer.  Both the
> >MR and the pd->usecnt reference taken by ib_alloc_mr() are lost.
> >
> >The stale pointer is also harmful: a retry takes the "already done"
> >shortcut and treats a memory region that was never mapped as valid.
> >
> >Deregister the memory region and clear the slot before returning.
> >
> >Found by code inspection. It has not been seen triggered.
> >
> >Fixes: 897e1c245773 ("net/smc: use separate memory regions for RMBs")
> >Cc: stable@vger.kernel.org
> >Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
> >Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
> >Reviewed-by: Mahanta Jambigi <mjambigi@linux.ibm.com>
> >Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> >---
> >v2 is Wentao's patch from November, resent with the review comments
> >addressed, since no new version came:
> >- Add the "net" tree to the subject prefix (Mahanta).
> >- Drop the malformed Assisted-by line (Dust, Mahanta).
> >- Say how the issue was found (netdev bot).
> >- Add the Reviewed-by tags given on v1.
> >
> >I found the same leak independently and checked the fix. Compile
> >tested on x86_64 (W=3D1, no new warnings).
> >
> >v1: https://lore.kernel.org/netdev/20261104022812.1484233-1-vulab@iscas.=
ac.cn/
> >---
> > net/smc/smc_ib.c | 5 ++++-
> > 1 file changed, 4 insertions(+), 1 deletion(-)
> >
> >diff --git a/net/smc/smc_ib.c b/net/smc/smc_ib.c
> >index daaa8a72da90..fa21d269196e 100644
> >--- a/net/smc/smc_ib.c
> >+++ b/net/smc/smc_ib.c
> >@@ -735,8 +735,11 @@ int smc_ib_get_memory_region(struct ib_pd *pd, int =
access_flags,
> >       }
> >
> >       if (smc_ib_map_mr_sg(buf_slot, link_idx) !=3D
> >-                           buf_slot->sgt[link_idx].orig_nents)
> >+                           buf_slot->sgt[link_idx].orig_nents) {
> >+              smc_ib_put_memory_region(buf_slot->mr[link_idx]);
> >+              buf_slot->mr[link_idx] =3D NULL;
>
> I took another look at this. Since SMC requires full mapping rather
> than partial mapping, I think smc_ib_map_mr_sg() should clean up /
> unmap on partial success, similar to smc_ib_buf_map_sg() [1].
>
> [1] https://lore.kernel.org/netdev/20261204055639.228261-1-mjambigi@linux=
.ibm.com
>
> Best regards,
> Dust
>
