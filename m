Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798142386;
	b=MOoEf/L96zGnQbUaDLyJeZ0SvFLLDvjlIKzoV2pTiKZAP4Mp560rd7r8kA1pdz1TpaXp
	 kjkPArD3MNpvLEd6K6IXmwO3QIaX9wy/oXhmvtnO/6TzEtr5dIrmjjriNd7CT58hlzjbj
	 uySvrkIwZTHAfwN6E+9KgcjVoBSs3EIMEPrOL9PdhT/i+4N4P20y31xfk2L2dwUzOhVet
	 FgHAbn+AvN5UhRkNADBhuc8WTWOlBzakeYE/EQUp/68pipP6zeESe+3xIs2oR+2u98VL2
	 slsEVIFQo4aM6NX1Mg3eG/2i/hmHmteILxQpuzSZqK4OlhPbipI9+czJyi09p6K6NSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798142386;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=+5mG9d2sV9elEnxjgdTu+hfAZhaa6+5P7Tl8jZgW3zM=;
	b=2wFJNdcUBjx3XfL85fZe0L+FCTcv4rO6vvR8AwZedIS5jQ+41tgF4s9uRBjIDdsjOCsO
	 ZWNP/1ZjtWSNFW9CBhQnI7g75uDvqnI8A2CQeEyvoDJyqgk+IUOKyCJTHq+SQiWz2K1At
	 SbUi9J4nRLKP33Az0Kga5CeIoWc808wNd0OYWuKPLqhARHA1VdPzWpU1F9zGyVR1vJsEM
	 bjQxXDJtDAprRTNJ23GkoFR1wbSJs9Q0mc8R1yzsD6EjyEWxmst4a2nAk89HvEVf/uXk4
	 0dZ4Yq1eHa5Z8pS2SWfFrh++4JXVlc/xSH/q4yFImgm25VZPQ/wnmmjksI1hBKmQwbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tasoulas.net;
	spf=none smtp.mailfrom=tasoulas.net;
	dkim=pass header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=abk6VQX3;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90102606A320
	for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 19:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90102606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tasoulas.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tasoulas-net.20260707.gappssmtp.com header.i=@tasoulas-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=abk6VQX3
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so18585495e9.3
        for <linux-rdma@vger.kernel.org>; Thu, 24 Dec 2026 11:59:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tasoulas-net.20260707.gappssmtp.com; s=20260707; t=1798142384; x=1798747184; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+5mG9d2sV9elEnxjgdTu+hfAZhaa6+5P7Tl8jZgW3zM=;
        b=abk6VQX32hJf7deCyzxGqCi56TrotTMP4VYIDtgZy6OLoayMamiqZkf3LqrC1iK0mK
         u2iqEXLMHp8r1L5u8CylbGlNnV28IgUUKLbEvfTBioklmCmz8ZX5jIq381cLtbwteF4x
         cjEWr2qUqYWwOqbGxcwFvW/t4iMpdA5CaImqUJOuA9L0H7fyLHkyWlffVadT4hz1TvLs
         4ptjUsacF2XS83T6WOJDAqhLtpBsOVZSW4qSumJyuegJapOr3lvm4BrQxk8s3TLurRls
         B6PnYIL4S+AKS13a6m3+9lADqPWSfsfmjKHa9HVWrtfbnyKPyetVeGgczP/DnljZKKzL
         8Lkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798142384; x=1798747184;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5mG9d2sV9elEnxjgdTu+hfAZhaa6+5P7Tl8jZgW3zM=;
        b=rwX9tc563qjG2wPpfaC8zxyrTDU3VHlxAiqWQpnKXxP31x2Vv4vZip5Ua11ScM46HB
         kYD58RydPas9m8h19ssTM43twYmxvbDCYdigILLB/wEA0gtIMSGf6ANZhQvxXE0Xb9RF
         X56ooh7qVSfMtJcCGQhWuMJlpP81LStSanm4JrZz8qmfPJChM1QD11VVcG4Ip/cQlpss
         iM5SrboPwxSWKczKSOHXuTzN3E7JNDBd7qVRwFe28mVeyhgovKpRx+AAwKfP2Y2YkLmG
         WQqywo4hXZJEWbgHxcWpByf4tF3bcrTRgTpesdocxsym8kTRZ05rUmSFeVez1uW8dPmY
         AB8Q==
X-Gm-Message-State: AB4q+uES91N7Vm8eJ0bv9NNGrwFBK5SGp8AEtzUGNOlrUva56bI+LI3k
	W6/Z1e7K8cx36kux36NDyox7ZQApYRpxdvJmVBrLxpTKMz4kCKfz6L8ZWCmVucZD3Cs=
X-Gm-Gg: AZFdTZf07BXqLVj09o4pc7f0gkaXI08eUXPakosrXoVYYLgBTyu2z+1TQDw7FyHE88u
	3GV1zuupYoeX5Ped3NyEEx3aR64DJ9H7wBOyttXdM7CNY/QHzak/G8DR163QdJyTeP+T3eiPN+B
	rJ5QHIYkLhLHzVZIsshcu1wAjTw5kpZku5sSUoSOatTqMt3bZ1q85qbZYMzlP26g/K7lmfwoHH2
	VezR4djwqEAozqfkfEeqSA1c10r9nw+ajQ5GEVnfteQ09PrTMTXmjICvqyFQXTMzJrlLBrQoYZT
	5JT0Aycw7wSOc+6qKBXZXjQT7QfwL18v1DhYDwrxp5EdHoi6PjmRun7gX+T23UV3eRH42BVXFbF
	1OtxdyXCMboI3V8Dtzjjow+L+WAMLXKQLnuWVDaBRfp9YkmCuC8ndOqjmm+N3znAG53pmyOX98j
	YJfCIUw54V5+Yes6U37JkjGHtsqo7rsrI/XnM/P0V70gQQf5oVzVdXuNVfxZDayMS2CSphqv4G8
	rXYprA8+a63f0rF0CMeOZdhkAR/O+ghw15Oz9fSTFwc1IY/8BwT6UDbJYqlZz+6uRAhvZfCyJoH
	/crrRgYLq5oZmm8suTLRzGTkpkNUsUfdR8t4IS9Xw/vVGJLQl1IK5yOyp8oaE137CuWocij1LvO
	JtEC8O3wV9HULjRKe7Gk+TmOngw==
X-Received: by 2002:a05:600d:4:b0:4bd:df9d:577c with SMTP id 5b1f17b1804b1-4bddf9d58e4mr78197505e9.35.1798142383818;
        Thu, 24 Dec 2026 11:59:43 -0800 (PST)
Received: from [10.10.100.5] (adsl-36.79.107.38.tellas.gr. [79.107.38.36])
        by smtp.googlemail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm581007675e9.8.2026.12.24.11.59.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 11:59:43 -0800 (PST)
Message-ID: <8c168c27-93c9-4e2d-91d1-51a693cb1d3c@tasoulas.net>
Date: Thu, 24 Dec 2026 21:59:41 +0200
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 0/3] RDMA/rxe: Fix send-queue completion error statuses
To: Zhu Yanjun <zyjzyj2000@gmail.com>, Jason Gunthorpe <jgg@ziepe.ca>,
 Leon Romanovsky <leon@kernel.org>, Bob Pearson <rpearsonhpe@gmail.com>
Cc: linux-rdma@vger.kernel.org, Vangelis Tasoulas <vangelis@meta.com>,
 Wei Lin Guay <wguay@meta.com>, Dag Moxnes <dagmoxnes@meta.com>
References: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
Content-Language: en-US
From: Vangelis Tasoulas <vangelis@tasoulas.net>
In-Reply-To: <20261224-b4-rxe-send-queue-errors-v2-0-1f7e227d54ba@tasoulas.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi all,

Sashiko has reviewed v2 (patch 2 is clean; the patch 1 and patch 3 
reviews are on the thread), but before I push a v3 series I would 
appreciate a human view on patch 1 before I send the next version:

For the Medium item raised by Sashiko, my interpretation of the spec 
makes it a false positive - I responded to this item in the v1 thread 
here: 
https://lore.kernel.org/linux-rdma/cc4c5f9e-5b68-49be-986e-a122c838ab1b@tasoulas.net/.

For the second item (low severity) Sashiko suggests reading wqe->status 
with READ_ONCE() in flush_send_queue(), for KCSAN pairing with the 
WRITE_ONCE() in rxe_req_writeback_wqe(). For correctness the 
smp_load_acquire() on state already orders visibility, and the status is 
read once into a local used by both the check and the assignment. 
However, READ_ONCE() appears exactly once in the whole rxe driver 
(rxe_req.c sge_offset = READ_ONCE..., and this occurrence was introduced 
as yet another sashiko-bot review here: 
https://lore.kernel.org/all/20260930184103.32EF51F00898@smtp.kernel.org/), 
so adding it here would be a "style break" rather than following local 
practice.

Is READ_ONCE() expected here, or is the single fetch after the acquire 
acceptable? I will take whichever the maintainers prefer in v3.

For patch 3, I consider removing it from v3, and follow up on this as an 
independent patch after patch 1 and patch 2 in this series lands.

Last generic question: is there any way to push the patches for Sashiko 
reviewing and addressing feedback before making global noise?

Thanks,
Vangelis


On 12/24/26 20:03, Vangelis Tasoulas via B4 Relay wrote:
> This series fixes three send-queue completion behaviors in rdma_rxe to
> match the IBTA spec 11.6.2 and Table 83.
> 
> The flush fix is a prerequisite for the two status fixes: the send-queue
> flush completed every drained WQE with IB_WC_WR_FLUSH_ERR, including the
> WQE the error occurred in, overwriting the status rxe_requester() had
> assigned it. It now keeps that WQE's own status and flushes all other
> uncompleted WQEs.
> 
> With that in place: return -EFAULT for an invalid MR lookup in
> copy_data(), so the request path completes the work request with a
> Local Protection Error (IB_WC_LOC_PROT_ERR) instead of a
> Local QP Operation Error (IB_WC_LOC_QP_OP_ERR); and complete a SEND whose
> data segments sum past the port's maximum message size with a
> Local Length Error (IB_WC_LOC_LEN_ERR), which rxe_requester() previously
> did not detect.
> 
> To: Zhu Yanjun <zyjzyj2000@gmail.com>
> To: Jason Gunthorpe <jgg@ziepe.ca>
> To: Leon Romanovsky <leon@kernel.org>
> To: Bob Pearson <rpearsonhpe@gmail.com>
> Cc: linux-rdma@vger.kernel.org
> Cc: Vangelis Tasoulas <vangelis@meta.com>
> Cc: Wei Lin Guay <wguay@meta.com>
> Cc: Dag Moxnes <dagmoxnes@meta.com>
> Signed-off-by: Vangelis Tasoulas <vangelis@tasoulas.net>
> 
> Changes in v2:
> - Addressed Sashiko review comments from v1
>    https://lore.kernel.org/linux-rdma/20261219190033.1659786-1-vangelis@tasoulas.net/
> - Patch 1: keep only the first errored WQE's status by adding a
>    seen_error latch - only the first errored WQE keeps its status;
>    read state with smp_load_acquire(), read status once; Fix the comment.
>    Add 'Fixes: 98e891b5e4d9' in the commit message.
> - Patch 2: add 'Fixes: c1a411268a4b' in the commit message.
> - Patch 3: move the length check after the fence check; gate the
>    error check on RC/UC only as required by the IBTA spec; recompute
>    the SGE sum in 64 bits and reject dma.resid past the sum.
> 
> ---
> Vangelis Tasoulas (3):
>        RDMA/rxe: Respect WC statuses when flushing SEND WQEs
>        RDMA/rxe: Return -EFAULT for an invalid MR lookup in copy_data()
>        RDMA/rxe: Complete over-length SENDs with IB_WC_LOC_LEN_ERR
> 
>   drivers/infiniband/sw/rxe/rxe_comp.c | 37 +++++++++++++++++++++++++++++++-----
>   drivers/infiniband/sw/rxe/rxe_mr.c   |  9 +++++++--
>   drivers/infiniband/sw/rxe/rxe_req.c  | 31 ++++++++++++++++++++++++++++++
>   3 files changed, 70 insertions(+), 7 deletions(-)
> ---
> base-commit: 3e89eb91d933d52e6d160df46d26516103537b7d
> change-id: 20261224-b4-rxe-send-queue-errors-cf87bdd8be7f
> 
> Best regards,
> --
> Vangelis Tasoulas <vangelis@tasoulas.net>

