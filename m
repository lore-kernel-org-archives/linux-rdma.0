Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897422;
	b=L5a99DsNYtJdDv4u0dnSEiMdN46FUAvkyj14K0AKGxlQbbf3eJFgNtj+9TskJ688CJ6t
	 FjXA2RnZ4eF9MhqX1l2yIZGWVfc/heXD6JLImlA0yyO0LyFSGhAyFxgYtLJTNpFDxbqAj
	 bWzhb50pvMRKUjRR41aTwythfYlz8H9RxhCpH+IwGJY3421hYgb9VaZnG1HJGDjeWdfEl
	 7/jVQ0/GMb4AGkhUPEDYXkwtulxqVvDjawIj9uO2VFIcf0Q9yPswi0LUNWx5o1THUNnzE
	 jUpd3QVeywb8dNuDKHfv8Yuc4AQrOSjO8AGO8UZA61s8E/UGtJp5mKkcR8hloWVnjwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=91lHZmDFaMlopm7M705XwoChelcSOabO2ylk2Ni8Gso=;
	b=fYrk95UJfpq/1ZZYhuyJF92w61W0tLo1C5GznsMW8+FSjwieuOxWE5qzGH6Fh0jIAGkq
	 3KFIgZPU3Y/G3LNniv3pvydBPYuXkMZNWVazaD47e/pkNJNMzSCxxisty6cS2YoPooD+P
	 PNLqrKcdEfbhtd130Fbw5Tk+xaK+TFG9oQNExzlfleBHrdl+z+tjeyryi3rfoWmbPC/XK
	 REXDi6LdhouWLBxegT/BndochJrgmfj0cp9wnskyp4kfRzTri58lG/IF01Wb2sqOuVvyL
	 pUa6MovDEeuBEbFeqTabHzs7jlI4RHgXA0+os+adhR/ekiBZIioATzHgzHEPMlcKaTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLOhMMDi;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A44D606A336
	for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 23:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A44D606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dLOhMMDi
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-509e025aae0so483778fac.1
        for <linux-rdma@vger.kernel.org>; Mon, 21 Dec 2026 15:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797897421; x=1798502221; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=91lHZmDFaMlopm7M705XwoChelcSOabO2ylk2Ni8Gso=;
        b=dLOhMMDiHf9Asy6rKRf5eNrtRQMUbn4k0zqd+G8EUU/ahi9xbG8QKhs3WkwbJkHDjw
         AmCyKwBaYYUp3ZfTahNoHXyQs7TLnh77lJ4za4Z8NScxlgd7BEZn6HdQrrCKC035AE2w
         ek82RD4h5+NsaAE8hHYHNgGbAR63za8dblmBolcfcnVtcqshRBnPRf5Fff73gQuBn6+Y
         pMmtSpQ4riT6uTl0h1750stdWchLsGd8SI5/L8jmEr+R8C3bzigoAg5iYrBYMJnkTxMu
         BK6a/zrNcz5Z68ERB/OBtzEtd7lGK5nZi9eDjUNHdZ0Swh5OqkCf4j7irRsxQOhz6kEt
         msXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797897421; x=1798502221;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=91lHZmDFaMlopm7M705XwoChelcSOabO2ylk2Ni8Gso=;
        b=SFW5ASF2l1Gp2OHBMWMRrxjb+YH9gCkv2/d2vIQnAAawsMhunKpIcr3fDy8yx4b5Q3
         VnZ6Ve8wR2D9MmuOEwkCIM+67xPflAmdlumNFmWkr3U1mtJN+JSXrqFmjPTpsdf88+vx
         UYbmwk/r/0sU1qFUfxVSs0MdBgsSZvp35/e8gI7NM8lQHt3ax5gEGzSiDgfdzSLxFlt3
         +22QYU3QIurKJwDI4Vh7jhpgGwGGT6xSlQPaZaelf8qDNhr4906YHmE3Wk/TmJhpgqHy
         bTIQgrN3SuNO1jCJENoiGwbJJoLsqKbvZYVRa3i7hhQN7IN51Y5fXqH6VtCYt8tngqFC
         hS7Q==
X-Forwarded-Encrypted: i=1; AL+hErG4K5W+MexpaMTjvm7dNbL9DE9mQ4V/LzXAQQTyD+Qrkdr79FjYkBhAAXcuwFvUZpN6MbObRYv6xide@vger.kernel.org
X-Gm-Message-State: AB4q+uEVufu96TcCjDvPVmlXJuM68sJV1HqiwuvpPwI4B6B2o17+oWgO
	sUY6OodGPz+bkUedz3bjCR/8XhhozPkWZYQGaILum0feJlE1sYgo/61hF71VphTK
X-Gm-Gg: AZFdTZdrc7l84ajAUGKSYQ35R6Z/t7xYMYj5RDoqIeHsweD/MOsI3eJ3PBHG3qO7Pue
	Eii5zOO/JY80xpFMb8U8O0LHmxTc74pYPyNv+oq4wyxXHqPqQHzb3TbVdYRlziGVjaRgKCEn15R
	ZxiANL6ykuXTk/MNSL8b6trwvkFFZf1CewBvwctzKbCkGp0rAOCQM7mMyAtGqW+Fj/RZDKqIgg0
	PePkH1eGkBNgkrNR8By5ZbXWH0j2NPieizNtHqJEfRvoogWuXKKuCodTrephA8rJOAyKYOxkSLD
	d82VnGRVp6nNfJTuoRK+DqSpywlUqIJ3Xzsrg3IqgHoAqc3xlRxZbbFi/2AzuwQ5/HvjZbTHQJ9
	XDdxwVMRPl71Yr/So5cyS2mDgdoiOzPs7Ijg5vour/b8ShecV/NETrib7Z9aq59r0P6RVlTLPoh
	cVE6s/UuC7kInfyOV6NyiiqIDrr5xcoPBWZPGJpL4EXAc9yRy8pTF9Bp4d+0VojUFUqMvB45OJV
	x8zT9qb8j1LyZ5tp/gX/hgSd2wl2pVkf/vAquWs2pz8cut1FqJ9/6GLtatf+ygZgih3PWaK+oVK
	iTkvONTtsc9m9xgawygIeL5vuxpGlJbElpqjLuoU18IWxs22NqpVL4McKjt94hDzyEwTezVNeJt
	lvf0uobvrUOK5AtTlyeXr3dkzIs/8/7iqd+Kdffk=
X-Received: by 2002:a05:6808:c10f:b0:4fb:c2dd:c7a5 with SMTP id 5614622812f47-589a396f4f0mr235210b6e.31.1797897421088;
        Mon, 21 Dec 2026 15:57:01 -0800 (PST)
Received: from Ai-Server.localdomain (131-193-35-125.cs.uic.edu. [131.193.35.125])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-589c14881c7sm47918b6e.7.2026.12.21.15.56.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:57:00 -0800 (PST)
From: Luyao Bai <bailuyao1997@gmail.com>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Michael Guralnik <michaelgur@nvidia.com>,
	Simon Horman <horms@kernel.org>,
	Shay Drori <shayd@nvidia.com>,
	Jiri Pirko <jiri@resnulli.us>,
	Jesse Brandeburg <jbrandeb@kernel.org>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH net] net/mlx5e: Fix unbalanced fmsg binary nest on dump create error
Date: Mon, 21 Dec 2026 23:56:57 +0000
Message-ID: <20261221235657.1021300-1-bailuyao1997@gmail.com>
X-Mailer: git-send-email 2.43.0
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

mlx5e_health_rsc_fmsg_dump() starts a binary pair nest with
devlink_fmsg_binary_pair_nest_start() and then creates the resource
dump command. If mlx5_rsc_dump_cmd_create() fails, with -EOPNOTSUPP
when the resource dump menu of the firmware does not list the requested
segment type or with -ENOMEM, the code jumps to free_page and skips
devlink_fmsg_binary_pair_nest_end().

fmsg->putting_binary then stays set. Since commit d17f98bf7cc9
("net/mlx5: devlink health: use retained error fmsg API") the callers
ignore the return value and keep writing to the fmsg (before it they
returned the error and the dump was abandoned), so the next nest start
or end records -EINVAL in it and the whole dump of the tx or rx reporter
fails: "devlink health dump show" returns -EINVAL, and no dump is stored
when an error is reported. The other failures in this function do not do
that. Without resource dump support it returns before the nest is
started, and when mlx5_rsc_dump_next() fails the nest is ended, so in
both cases the rest of the dump is still produced.

Start the binary nest only after the dump command has been created, so
that every path that starts the nest also ends it.

This was found with an experimental script that looks for error gotos
that skip the release of something the function has already acquired.
We wrote it for a research project that turns review feedback on
earlier kernel patches into search rules. The hit was then checked by an
AI code review agent, and I confirmed it by reading the code.

I have no mlx5 adapter. I tested in a QEMU guest on
v7.4-rc7-58-gdb76e4b3b62c with a test module that registers a devlink
instance with a "tx" and an "rx" health reporter whose dump callbacks
are the unmodified mlx5e_tx_reporter_dump() and
mlx5e_rx_reporter_dump(), on a hand-built struct mlx5e_priv with one
channel and a struct mlx5_core_dev whose resource dump context is
zeroed and so knows no segment type, so that mlx5_rsc_dump_cmd_create()
returns -EOPNOTSUPP. For each of the two reporters a dump of all queues
was requested over netlink (DEVLINK_CMD_HEALTH_REPORTER_DUMP_GET), and
an error on one queue was reported with devlink_health_report() and the
driver's dump callback for that queue (mlx5e_tx_reporter_dump_sq(),
mlx5e_rx_reporter_dump_rq()). Without this patch all 4 fail: the
netlink requests return -EINVAL and no dump is stored for the reported
errors. With this patch all 4 produce a dump, in which the resource
dump sections are present without a "data" field. Only the
-EOPNOTSUPP failure was run; the success path was not, there is no
device to answer the command. Not tested on real hardware.

Also build-tested: x86_64 allmodconfig with W=1 and sparse (C=1), no new
warnings.

Fixes: d17f98bf7cc9 ("net/mlx5: devlink health: use retained error fmsg API")
Signed-off-by: Luyao Bai <bailuyao1997@gmail.com>
---
 drivers/net/ethernet/mellanox/mlx5/core/en/health.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

The fix and this changelog were drafted with an AI coding assistant and
checked by a separate AI review pass; I reviewed the analysis and the
change before sending.

About the Fixes tag: the skipped nest end is as old as the function
(5f29458b77d5 "net/mlx5e: Support dump callback in TX reporter"), but
until d17f98bf7cc9 the callers returned the error and the dump was
abandoned with -EOPNOTSUPP, so the open nest had no further effect. I
used d17f98bf7cc9 because since then the callers go on writing to the
fmsg. mlx5_rsc_dump_cmd_create() writes nothing to the fmsg, so moving
the nest start below it should not change the output of a successful
command; I could only check that by reading.

The test module used for the reproduction above is not part of this
patch; I can send it if that is useful.

diff --git a/drivers/net/ethernet/mellanox/mlx5/core/en/health.c b/drivers/net/ethernet/mellanox/mlx5/core/en/health.c
index 45574f8b10eb..52c52736e408 100644
--- a/drivers/net/ethernet/mellanox/mlx5/core/en/health.c
+++ b/drivers/net/ethernet/mellanox/mlx5/core/en/health.c
@@ -193,14 +193,14 @@ int mlx5e_health_rsc_fmsg_dump(struct mlx5e_priv *priv, struct mlx5_rsc_key *key
 	if (!page)
 		return -ENOMEM;
 
-	devlink_fmsg_binary_pair_nest_start(fmsg, "data");
-
 	cmd = mlx5_rsc_dump_cmd_create(mdev, key);
 	if (IS_ERR(cmd)) {
 		err = PTR_ERR(cmd);
 		goto free_page;
 	}
 
+	devlink_fmsg_binary_pair_nest_start(fmsg, "data");
+
 	do {
 		cmd_err = mlx5_rsc_dump_next(mdev, cmd, page, &size);
 		if (cmd_err < 0) {

base-commit: db76e4b3b62c3466ba829ce49da26324be6ae1f2
-- 
2.43.0

