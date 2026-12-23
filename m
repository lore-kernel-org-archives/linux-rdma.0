Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039589;
	b=QwucKAz5AylDERHgx4+jWLoGBbnjLd/V3/L6X+s4p866J/zfCjXYs0GPoDAOcKWa3NRQ
	 7mA6Uxw6lehzhZp5nRUdG0UgZoxfIeYJ20vR0Nuv2k4YNw+7RrtLuncfVYTMauHVZ4bSc
	 P0xzO6wallUFrY6qYRHBjM9gviOWn1oTNdWwh187ZZlVcrmL2YHweFX4tammJLD9yZybu
	 +u/rqtshRbqEzUnVSaPhM69zQ+Q3D2N/TVTakW2gXbY2wXLDqPrluppbmj8vDS7kBlR3q
	 qJpchFv/xpwhdAtO985X2bg+P2rfsvymj8cDXAqOdc+TRQIwclAuehXTbIDo1hZbpdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039589;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
	b=FToeW1IvHMJqk/P7DQC5S+wZusA2lN3uJRqsImxkxTRYMkLyGo5UA0/1Wh9OiDTH/NjG
	 isQTpPgT2rySIog2cE5EyE5OnKnveaO7oGnkUbAE8KbRgSfaWaY6S3EBqEw23kEljYY2R
	 xuh7myq4RhQPDFubYQ0dsRolfdoZ7vkswsQNfb/H04aL6ONM1p2e09PT7LsfPJi3wSpNh
	 PGqjNanmtTp88VdfFt3F+F1/VHjxBQfY1E9zIBi0Dxnvuj46UE5uChkI2dVfxcdgHFxqt
	 ZIE6yT/9tiExrK2QgUVnNSyd9O3Mnq67J33Nv8/06w1ep45ru3hpdHNd5xT7muIEt7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=presceralabs.ai;
	spf=pass smtp.mailfrom=presceralabs.ai;
	dkim=pass header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=EbrWRgRF;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD9A606A68D
	for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 15:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CD9A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=presceralabs.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=presceralabs.ai header.i=@presceralabs.ai header.a=rsa-sha256 header.s=google header.b=EbrWRgRF
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b9c5e97dbfso1175037a91.0
        for <linux-rdma@vger.kernel.org>; Wed, 23 Dec 2026 07:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=presceralabs.ai; s=google; t=1798039589; x=1798644389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
        b=EbrWRgRFSUIXZUi0g1QSs3dAyA2+gdwTe+xg7Ob6KJ1JrLwwvI+yaH33FaEiRytGjx
         J83Z+PkqFpiiJho+n9og05rbnXziGRvrskNagT6C5WuSpxolX8lG6fZf/r+dNP5+Xol/
         85fQszFF7JO3h7YiLqD4uX+V2upj9SVuDhVuB+wDz0I94XwgDrnXYKyq1hs1yYP3aXqB
         eMQeStzK1IJKcfSqz7gL1oVktVg0/gVhVZ+lQZMEV/+FCXDVWypwK6gefhhLAd/UgZl9
         jS7Qvko/BZJOWDR0fSUC5XExhzhRBZwaEAzky8jHrFHsorWwlYByrJi+U0CLPHt7myow
         g/YA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039589; x=1798644389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rl8nkyeZCfF77BfpsDttv+gvyoIRq47EziOLYyJXz0w=;
        b=aBSTSzLrbPCBF2jw+F0aKpxe0oKFYjEQlWaLhvaChPlhag0+NtY7E/4OgSnNgQV3QX
         iJefAPcLqb8rbGN3R2jTnn18Gu1zbBzKspRXWViwmhsJgAwcMh9My3MpVRhyTFeHf/PZ
         +CrtWwyvJ20Co1HRWhEYunW+IlaNjWkZt+LTM7WvcTvblGvKe1gejEUwBVxpdMfKv4+F
         UaSVeMUeEPL7OzJ6s7B4wzXvIPPPxgLQGZucJgZPUPiu+2wfqSz8t9C51SKAdnxVsl9b
         QNDwjr/xHGDtdMQ3DAvhMRjsaR2wcQ4XgfXbRKl7qkIFGZE3TC35Pyrb5Vo33BVeqzG4
         E+UQ==
X-Forwarded-Encrypted: i=1; AL+hErFPqqneVBkZ+5KTwMWHpRtbiE+ZtOsofjt5cR03ypQ/wr+sh3IMGqtT0eAcUWuS1YIxmVemAiQ4hdj5@vger.kernel.org
X-Gm-Message-State: AB4q+uEY0kMGJtI8uX2uECLXIUFSZX4nblNy6RSVBTaP4XwKSMzVW13B
	HXF3g3FYISOoqwRJav4Gb+43VSTpST8o0NuKmBS89GlNcgFmyG80ZT9uOxz71DUUn7CB
X-Gm-Gg: AZFdTZd3q6ZJBYAE8/7lMdc70A53rFEJu40mA2XxFVgyH8FMgomjLgYjaNz4WkKNxSC
	vwLWdnEEo8XyRVWIxe86hHZBQMALKuqJ+hwQIfQ5wFDxX/1S+imz3emGJrDJckrNHKZCpACqC6H
	5uklgUkQtuJOdOpBp+8ftymDoTMIrL449N0EWCG29iOQvjhQHG2BRUjoS116DNam7o55U1GfuEu
	EhORIlTf6kp6Mdjo3+gKPRviN0H915FqnoWsbp6Q0MJouc1YJ4rzlsE/VI7+XA7wb1vbzuErCmw
	bA8u8EXPV1qdyujqBX4LcfjxfeYVVXtVZ8EHdep9+ml8X4ghTHMpg/SMIFYo2CksuBgtQAcEHyi
	sSXMQk5RqM2O1OA1SPYuJw7frDgGkBV0lxDI7pyjitTuhleWwRoAjKRSYVle4I2H6jszIUUodaP
	H511Jo11/bvl6zruHrdq6aKdfXhWd3iksXkkogadQJlJKeuwU2ULI7PW+nJqx8hfc99f/eBzv2A
	7X558XlOmu1Jol26cpkmXBMCi8oAABTOLCm7Ncyn18con9ZfiY/K4DTo+v9IPd8jqdHzKNqPVBZ
	xQeFXW5rgBQK7BdNRE8vMO2c1keG6nhZ43mAQuj9Xzb79Q==
X-Received: by 2002:a17:90a:16cf:b0:3bb:d76b:6795 with SMTP id 98e67ed59e1d1-3bbd76b693bmr2728682a91.10.1798039588947;
        Wed, 23 Dec 2026 07:26:28 -0800 (PST)
Received: from sparc01 ([106.51.126.61])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6b23d1esm23151409a91.9.2026.12.23.07.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:26:28 -0800 (PST)
From: Piyus Kedia <piyus@presceralabs.ai>
To: sashiko-reviews@lists.linux.dev,
	Allison Henderson <achender@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	Simon Horman <horms@kernel.org>,
	rds-devel@oss.oracle.com,
	Santosh Shilimkar <ssantosh@kernel.org>,
	Avinash Repaka <avinash.repaka@oracle.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: Re: [PATCH net v6] net/rds: fix FRMR use-after-free of the QP and cm_id at shutdown
Date: Wed, 23 Dec 2026 15:26:21 +0000
Message-ID: <20261223152621.3044821-1-piyus@presceralabs.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179802811866.179043.3761136736127896438@kernel.org>
References: <20261220091249.1574794-1-piyus@presceralabs.ai> <179802811866.179043.3761136736127896438@kernel.org>
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, Dec 23, 2026 at 12:15:18PM +0000, netdev-bot+sashiko@kernel.org wrote:
> Can this wait_event() hang the shutdown worker if a send-CQ completion is
> never reaped?

Yes.  On rxe, with a debug knob that drops the send CQ events while the
path is disconnecting and a connection drop right after a REG_MR is
posted, v6 hangs in this wait.  v7 waits with the same one-second
timeout as the ring wait below and kicks i_send_work, which reaps the
REG_MR and LOCAL_INV completions.  With the same knob the map returns
after about a second and the connection comes back.

I kept the wait ahead of rds_ib_flush_mrs() rather than folding it into
rds_ib_conn_path_shutdown_check_wait(), so the flush and the ring wait
still see whatever the last registrations left.

The same test also hangs the kernel without this patch, in
rds_ib_flush_mrs(): the flush waits for its LOCAL_INV completion before
the re-kick loop too.  v7 leaves that alone.  If the QP cannot be moved
to the error state, the REG_MR keeps its i_fastreg_wrs slot and the ring
wait waits for it just the same, with or without this patch.

> Can the handler then write fr_inv and take the fr_inv_done waitqueue lock
> inside an ibmr that has been freed?

Yes.  With a delay forced in rds_ib_mr_cqe_handler() after the state
change, KASAN reports a slab-use-after-free write there.  The code is
older than this patch and needs its own fix, which we plan to send
separately.

> Should rds_ib_post_reg_frmr() check for FRMR_IS_STALE after the wait and
> fail the mapping?

I think so.  Our stall test shows the map succeeding with the MR stale,
with and without this patch.  Failing it changes what the map returns,
so I would rather do that separately too.

> Can rdma_read_gids() then read a freed cm_id, or rds_ibdev->max_sge
> dereference NULL?

It looks that way.  This was raised on v2 as well, and Allison noted
then that the info visitors are outside this fix; v7 does not touch
them.

v7: https://lore.kernel.org/all/20261223152349.2630576-1-piyus@presceralabs.ai/

pw-bot: cr
