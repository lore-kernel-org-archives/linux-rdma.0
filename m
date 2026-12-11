Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797033049;
	b=MMMrKIeATFiFLMY2EBnQ9Eahu2qttSKAzi9SkKJathVm1TAYSRLV1LlYKiqcXwkBRabS
	 QlKxEAhzoBWqjWwFpx555XFK/M7GL3uSeMiShOFnWFfgb5ydFck0t1oPXGpHz/Z7HF7qr
	 nZwuWJLGXQr4YHTB9/ViyHWMvkBTh2htbUW31I/UZ1lIQSgGRvYVTjVFN9lpzSvxny9ls
	 SCbam14pSlXiC8n40RmuXBopskb7ADx3RVKXlRzhK9lAvz5nOYJXzU4dgxrj2owhG+A5R
	 P1E8JtVCMer/9CAFdgyCNhMP7V7TcF8ov1fLro51/bf0wU+/sJJVpgerkGIiEBDk48A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797033049;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
	b=jgDX5NM6u45OYpB/mAmQEfajHY8aUBuY9Bt8k5sjAvybdJEoEoIv374o22VMkacEnOiM
	 8iWRDhlhw3QSsIE1ir5JGpQdxGzr3fmMNfBf3VD9fVihB8YaBJFUkIDN1Nk5rUaIs5uN+
	 ARkfyQOnsftPpyBJJPJBgwFCplKdnY03rqEAdatR7lRrX21xBr0h/97m7r5sITHEWaUd/
	 yllWE7UC3k37buavyWKYQFB359PjDDXhbHE85MEHml11kIwzyLJ9a90HezOUKasDxYteg
	 XP8mWbyaeAr17XmqzlTXOtn26z5+08JVfi42q8af5YioAVgfNllEswZNas1AId+nAtQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vmh83Thp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.54
Received: from mail-oa1-f54.google.com (mail-oa1-f54.google.com [209.85.160.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2D8A606A31A
	for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 23:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2D8A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Vmh83Thp
Received: by mail-oa1-f54.google.com with SMTP id 586e51a60fabf-4932b13c4ccso869186fac.3
        for <linux-rdma@vger.kernel.org>; Fri, 11 Dec 2026 15:50:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797033048; cv=none;
        d=google.com; s=arc-20260327;
        b=F/LBXxUA375ZfZBvpyoK86UXExdjGipxEZ1Otq/OBIEfHW5MO8grvvltWSysrbQj0v
         xHjLbUBlGoWmJYCBkbPa3TYryNqUcdGJxmpAmbr5u3evObc2KREVvCofpu+JKaNxeKO3
         63TpgHfwezza/UTNNISrSbiXGvC+yGludabPhDiE0LQ1a/H2ZuFrXNyJC4toenYWufbJ
         0XSKJQMPEpVyqAg9fHnR05Bdqm5SfxPAExeaoFNZASBNzugxi1+sOaGMNZUWVEoOrQKr
         1o3zar8E5lfbX34FpsyXOca3PIc9JAeLPlpNcOEt2AkzfBiqX8EGnSxm4MR023IIwm4v
         Ka5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
        fh=wJxRqd4NaUpm/OtSgOHPywCN96JzD8cV9KMGmDQFkMU=;
        b=Vrm874eHu3bWVXj43hkD3rysMuQs2+Ix5X3L89HWB6047WPIIDV4V43uhMgrrq4+EU
         LM5gI8WaTEKc2XtezGmgMy3eTybm873UzpaH61YIrXW91biltHvCIrI/wqdm1BxIL1yk
         SxOhVnta1NtO6Sm/i5Ri93vmkWREWBbCo+DYKEGaRWwngnsBwSHr2ZKUg4ZS0yLOyxX5
         e2MyPtvUN8CEkNd6jMQthbo4wXre6LWtl/SH7zP4IQAThu28zS3wEIttEbaztQ11hZzZ
         enqjFKFQBgerjaN0hSy4bXYk497o1gzfR1UKrKMIqraV50rHKgmNydgqOjRQVYSzNKSx
         h5PQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797033048; x=1797637848; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
        b=Vmh83Thpu+KJmBfyUvNxQEmuW0m/T3fGUfqaJz1rjBX91GPqbWQhJKE0cgSm7Q1jOG
         T7IKctNVEIbgfD2Nvw2JkEWwoU6is/MC9JOy/2F2kDtqOc2cuK5MX0s3ssWoSXMfps7n
         tOud0kD/od/jhHO2phdTB0I7NK46uBRKlahe8DknZntKTNpnXvjWcNt5B9oURv31b22o
         zEY1GnkhgJvObRt5Xzg/6MqKQhTk5meXsesezfdxKNHkem1Voml0LSOoEXYc9x5TSgLG
         CsXFT36lDzYZGJrxdPoSa2osCPXQ93HBbpB4aASDC2SFjGIeP/UjEWpdmAHXw4K938Kn
         kQzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797033048; x=1797637848;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VgEkfL9qtbBfZW1fMj4JochhZ897WLyi/Bs2mNRyERA=;
        b=wEvz4M/J2XtMaSxtuz8TQd7b5R8b1HES5r2EVJzp0bbc9Iysu0QCCLtrEqnmjHiSPo
         ZeRg5MFwfjse/jKQLCJk+tyPUXVULVMp26sRaYjMQn4IuMS2hTU8NtD0wK4AUPUUWiuo
         PQjPGFRRf7ygeW2i4BAI6FBK3u9i5vST2T/1GRGI5kfaRErDYGHiM+BUzBd8SDjZK38h
         1UCPWjO49kW/OjnyqQ59BMhATPA/amGc6O+7OlD5BH0P6cKumfZetijkYIhe+HrQc6RP
         cdbuMKBgSsyotj9DrU9GCHg/rt/h+vDinC9x3UpBNMne+9cGNlg0YmAw9B6Mw0FoqVeR
         sgiA==
X-Forwarded-Encrypted: i=1; AL+hErF0MMR3DrKPsStiHm3mFbPQJUxU8l8jzkVAFL2Ja8mTX1fzqmuj3/rDf1nrB9GhPEaQpc4+CJew2YNN@vger.kernel.org
X-Gm-Message-State: AB4q+uEKY8EbpqINnZDUe5HtrH3n2mFXfrIsld9pZhFysP3fGXUFmUrB
	PgnjwqWIiGfPxGj1V/mV2m+qoHFMfGmfc1lWTSc1ibf4dvcG2BLjtOm39GG721HekYpKD0y0e1P
	akE15ChqXvQCbv4kiseyrsKvhySsHVq5ONNN7mHAz2QPjRNyekrTPsTLcjbE=
X-Gm-Gg: AZFdTZdBv2DUS3gIR5NR9LaAhr5XnBYGJjFAVzSpJRQkpjEaqsNfKKTvzKdQ9pMSfEB
	qUXwAwARvboy0X0g1ozC5ICzx50ZYpC7qlnTiRqk4Wlw/GFfmj+oyj3w6EnaQD3g0Ox8Ua2nMCz
	SUbzmUL9Wrg8qzWkWTGSzYX2r4cEEo9+MjGiAr9rfXWFeC28X992uTz9dEvW2hFNuSQ94sFxI26
	CmrPQ8KE5wR2lMxrsz94naY2joRy70JThaRbVDfSsw08sBGYZn59sbnrnOpw6pH6vxUZTyv5qVW
	RF5nUXqC3JlVzVjmBJS7sbzQAw6zsYuR35itA32sdxh3PPBdhXczmz2ImakbAbhqS9JRFyR/YSG
	hoztP7oNfY1CP6NRrYuAVELuTML3MD0oBhprxK54xPne/EjbYU3zT5ir1vshF4HyP2QgsMfAjKn
	ECiBs4PdYNccF0TAFaYKa1OIAsnKA=
X-Received: by 2002:a05:6870:8086:b0:491:8695:3323 with SMTP id
 586e51a60fabf-4fac48356efmr3996960fac.24.1797033047272; Fri, 11 Dec 2026
 15:50:47 -0800 (PST)
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209030522.1257086-1-jmoroni@google.com> <20261209030522.1257086-4-jmoroni@google.com>
 <sashiko-outbox-260022@kernel.org>
In-Reply-To: <sashiko-outbox-260022@kernel.org>
From: Jacob Moroni <jmoroni@google.com>
Date: Fri, 11 Dec 2026 18:50:35 -0500
X-Gm-Features: Aa3M54pHuZNjmXt_PrHY_2ZjtevCRtgWstWmH3OswFwObRHPb5e-SsL1i9-4_Fo
Message-ID: <CAHYDg1TNre0COY1cGvyo5f0TN4U8ZUSfoCcEz+z=kmgiDd1rRw@mail.gmail.com>
Subject: Re: [PATCH iwl-net 3/3] RDMA/irdma: Wait for the reset when a dma-buf
 revoke fails
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, linux-rdma@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> [Severity: High]
> Can irdma_wait_hw_reset() deadlock for the 30-second timeout during
> idpf_remove() or idpf_shutdown()?

True, this is the same issue as the remove/shutdown finding on the previous
patch, just reached through a revoke. It requires a dmabuf MR dereg to fail
(e.g. device error) at the same time idpf is unloaded.

The WARN_REMOVE event in v2 will fix this as well. It will be sent before
idpf_vc_core_deinit(), so a revoke that fails during the removal no longer
waits, but the reset is still technically not confirmed so the pages are still
released like before.

> [Severity: Medium]
> Can ignoring the false return from irdma_wait_hw_reset() still allow
> DMA-after-free when a reset is not confirmed?

The revoke callback cannot fail and has to return in bounded time, so
if the reset cannot be confirmed, the pages are released as they were
before this patch. That needs a failed deregistration (e.g. device error)
_and_ one of:

- The device never completes its reset. The timeout is intentionally longer
  than idpf waits for a reset and it completes reset_comp so that each
  subsequent destroy doesn't need to wait.
- irdma is manually unloaded while a revoke is waiting. In v2, if idpf has
  already started the reset, the revoke will keep waiting until the timeout (by
  which time the reset has probably completed). If idpf has not started it, then
  it cannot start until removal is done, so waiting would only add a delay and
  ig3rdma_core_remove() still ends the wait.

I will document in v2.

Thanks,
Jake
