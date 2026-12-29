Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584221;
	b=eM20I4A/VWT1yuqLcmXGOrb1+hhWw4mRYyCtBSFGv81IC+YqXJ4aRooTAA2pmOtKLJpK
	 14OkXIxS55AgfZqgYMF5eeR4pQQxDdF2IgZVB5K7IMgzd1k9w5jLZfKOv0Q0KvBZbDYev
	 3eSmviz7Hrc1+B2R8bHqOI7bODUVE6tg9zwBlOEQBeuRdpFowU4nEG3g3F677OCMobYGX
	 lrN7bxYYysAkRJBLj/2Y2N6nOzQl8WdvrHtwfRjE8v2qnrljZEWdFBbYuoXH6Ws+nkZaa
	 g3//pLRPONfc01EMPumevarnQgQGZCDMd7F1IYL+vwR34X0RfXM+2VnwvY53KbmKBkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584221;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ipO+CmiD1o0UXk2vzFBeeQdPrjetiunjtbtD+tcfIoQ=;
	b=EttXSD19iI6avUy9ivppMOGcUZdTqd0cXF3KVYlqsCvUkY3uZaLzp+andwIujL3kJrQd
	 efvL4d1/Ny4MGl4xxp+Xj2rpTBEj8ql29WPcCEJJS9kEp8efk3gIeuTOjQr6vwiWBpQX+
	 1AotRcOVmkEbt5U12ooTCtgUUBSvUJBZ5GDF53brd23IWCs4XYcQFdrpwOrVshKeP1AZB
	 5kpYhITs33hS7CJMSmL+GsCx5GLltIXKqCnIc610UIcJBgdUnkP7v+PiLfDgmmZOsDhrb
	 iJqgJpJG16rKlDN6RlXgvxyhu0YuZBXs96FYqz6UBX698WeXcoc2vVMsMEHPKkgusrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMlSjy2z;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2152606A31F
	for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 22:43:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2152606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aMlSjy2z
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f71330bc20so56889615ad.0
        for <linux-rdma@vger.kernel.org>; Tue, 29 Dec 2026 14:43:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584220; x=1799189020; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ipO+CmiD1o0UXk2vzFBeeQdPrjetiunjtbtD+tcfIoQ=;
        b=aMlSjy2zbtb0rPnUNbzBSHhIox/8lzSTME1HmkaqGCWBsRjzx/tp+XSvD3sMTkH8uF
         iq+8NtgO3/XB79WP7LMxd+fOMUjyEBP469RqZGRFzu94N+f1zMU+a5kKF6zDL+nPj+CJ
         HRiUe01gn5GDuYZoe9cm9qUEbxvVXaNTCeYLFmuKkVT9A0Q8c9qDaHc9x81DzTK4DUn/
         GTWh26cEWa7YrmjL588wUEfqIziOW8IsdCqASVdGvuJP/383n6LDDnlneouDPlK2G350
         PIWpQMH4RqaGoLuMwMEx6lZjXZBXgj6xuPAyubRoqBuW9GeBRXuJa6urWnRPNYxGwZLE
         f3fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584220; x=1799189020;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ipO+CmiD1o0UXk2vzFBeeQdPrjetiunjtbtD+tcfIoQ=;
        b=S3f4DoeQ9cJlEvWF8bmlSCwfvXEbHg90esuqnckh2cAcD1oT/GlcnlhTV/ZCVb5wOD
         760TeYwEwLG6X6rAd2aRkYuYsMYBKtlk9Fq4r5j1qqGXpgyzFOjGxBCDbBSnsQGQR4PV
         UA9Vy9ne58c1yOPNPd7Vm2lctrnOodgwy3bXJ6iPh5q2NKThGeTtSHCjaomBId73CFtJ
         OvuSLa8lKG3uwlyJxC6Zh56FScQxsWG0TOpg3BeuE6Mm/tsSxL7DwGXUbiJ8y0X+htsp
         T6j1GhltYayQ/pZIcuwihKNaNrExUACZGBo8SH8L/rHkmy7zKjmYIFJ79a0tp4GDlm1D
         gqSA==
X-Forwarded-Encrypted: i=1; AL+hErEue3PUOi3vbv6RXpPo2RUKBU3kbL/z061C2f1OYXdYNvcLeCcUfIpqbo+Pv4lbe2niI8O7EAtaVBR+@vger.kernel.org
X-Gm-Message-State: AB4q+uEtGgpUlAw9mx7Hn1wUMCyLeNw2nKv1yxUypaInm5B7a+QUCF5R
	rQXs/vwWgDfUzEBTiMvttpWlQIwN07djuA9vRqapQQwEBlfZzN9VUe4XfD+mp3lfgck=
X-Gm-Gg: AZFdTZc0hRBqPmgbeHRzyDqFvT+BdE27KrDU6qZFO32UGficXw23n30Nx/FoTvdINwi
	1ZLJY8NX0ETIxV80ErCZp5nVCyZj9t0/nvgCZo+DxQgDcnXWQvi9QSqk51eJzl3s1TOx2UXWNAW
	FVtbZA7dDpQniDw+PL10GKDAeFvyqw49rXv9Msd9eeH/ce58IHwiff28DUdKz9AL5j59Eea34YV
	lTAkS2+/ASJ2SlokmZLdJ8f9q5viRxrl94VnVU/FEDXe8cgAXvjny/vstc9rEf3gDsTRd2vrpAJ
	xcNOIN0SGU2av8F05hd1CejMldtHNP3MFl7Dg9ub+SmW2bfpyvOz1q9SaewAlw41RHfQzR8agmU
	sg8alMptp9513iPiXtUXaw39/KOpjN8FBW2x3dZ4TQ0+xvG+JyqqsEZ2dD2TbtlB65gnE0yO+3F
	UrhoAr082xWhPHvSCvxx441e9FYf6DzyC84h3igJLBWiPL6Tbqyra4VrneQoWGrJatXzINiP4Me
	iCJ0m1p9NQV5UbRFNkWxJq0FYz38HUvWr29zN8Eohu9ELbPlendstxQsv0uMgpC51J6LRRZ2Xqc
	+Cr/6Ps6d685GXUNch7Js7rhyP6PR+JFWB7yWEdhArbeLZX4OlfctcCZO+dRNA29yVgXXaXKuY1
	Kuw82P4KDZJomjlqRCdvkd5qcUNgXbur3b8ZK16bwiGNDsb0dfHo=
X-Received: by 2002:a17:90b:3c84:b0:3bb:a3ae:9d27 with SMTP id 98e67ed59e1d1-3bbbb7c7013mr19829691a91.41.1798584220125;
        Tue, 29 Dec 2026 14:43:40 -0800 (PST)
Received: from localhost.localdomain ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcbda8ac21sm3030557a91.1.2026.12.29.14.43.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 14:43:39 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Zhu Yanjun <yanjun.zhu@linux.dev>
Cc: Zhu Yanjun <zyjzyj2000@gmail.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Leon Romanovsky <leon@kernel.org>,
	Daisuke Matsuda <matsuda-daisuke@fujitsu.com>,
	linux-rdma@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <yifan.feng@bytedance.com>
Subject: Re: [PATCH rdma-next] RDMA/rxe: Translate ODP IOVAs to user addresses
Date: Tue, 29 Dec 2026 14:43:37 -0800
Message-Id: <20261229224337.34351-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
In-Reply-To: <1a1c3cbe-4f5d-4abc-9627-6f4419059b55@linux.dev>
References: <20261225193344.98893-1-evanfengff@gmail.com> <1a1c3cbe-4f5d-4abc-9627-6f4419059b55@linux.dev>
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

On Fri, Dec 25, 2026 at 12:56:12PM -0800, Zhu Yanjun wrote:
> Thanks for the patch. Just to be thorough and verify this scenario,
> could you share the test program or reproducer you used (or let us know
> how you tested the iova != uaddr case with ODP on rxe)?

Sure. I used two small programs. Both are at the end of this mail.

rxe_odp_iova.c registers two pages with ibv_reg_mr_iova(), page 0
filled with 0x11 and page 1 with 0x22. Its first argument selects the
MR: "normal-" is a pinned MR and "odp-" adds IBV_ACCESS_ON_DEMAND;
"unshifted" takes the user address as the IOVA base, "shifted" the
user address plus 4096, and "odp-zero" takes 0. It connects two RC QPs
on rxe0 to each other and runs four requests on the MR: a READ of 16
bytes at the base, a WRITE of 16 bytes of 0x5a at the base, a READ of
16 bytes at base + 4096, and a fetch-and-add of 1 at the base. With
"atomic-only" as second argument it runs only the fetch-and-add, so
that an earlier error cannot flush it.

advise_ioctl.c registers the same MR and prefetches it with the
ADVISE_MR ioctl. It builds the ioctl itself, because ibv_advise_mr()
returns EOPNOTSUPP for rxe in the rdma-core versions I used (the first
program still calls it and prints rc=95).

Setup and run. The device name rxe0 and the address 10.91.0.1 are
fixed in the programs:

  ip link add veth0 type veth peer name veth1
  ip addr add 10.91.0.1/30 dev veth0
  ip addr add 10.91.0.2/30 dev veth1
  ip link set veth0 up
  ip link set veth1 up
  rdma link add rxe0 type rxe netdev veth0

  gcc -O2 -Wall -o rxe_odp_iova rxe_odp_iova.c -libverbs
  gcc -O2 -Wall -o advise_ioctl advise_ioctl.c -libverbs

  for m in normal-unshifted normal-shifted odp-unshifted odp-shifted odp-zero; do
          ./rxe_odp_iova $m
  done
  for m in odp-unshifted odp-shifted odp-zero; do
          ./rxe_odp_iova $m atomic-only
          ./advise_ioctl $m
  done

The kernel is rdma for-next 3e89eb91d933 with
CONFIG_INFINIBAND_ON_DEMAND_PAGING, without and with the patch.
I ran it in QEMU on arm64 (rdma-core 50.0, KASAN and lockdep on) and
on x86-64 with KVM (rdma-core 44.0; the patched kernel once more with
KASAN, lockdep and UBSAN). The result lines are the same on both, and
the kernel log has no report in any run.

Without the patch (the lines that show the fault; the requests after
a failed one are flushed):

  ./rxe_odp_iova odp-shifted
    READ-FIRST DATA first=22 last=22 rc=0
    WRITE-FIRST DATA page0=11 page1=5a rc=0
    READ-LAST CQ id=3 status=remote access error(10) opcode=0
  ./rxe_odp_iova odp-shifted atomic-only
    ATOMIC-ONLY DATA fetched=22 page0=11 page1=23 rc=0
  ./rxe_odp_iova odp-zero
    READ-FIRST CQ id=1 status=remote access error(10) opcode=0
  ./rxe_odp_iova odp-zero atomic-only
    ATOMIC-ONLY CQ id=4 status=remote access error(10)
  ./advise_ioctl odp-shifted
    ADVISE SYNC-LAST errno=14
    ADVISE SYNC-WRITE-ALL errno=14
  ./advise_ioctl odp-zero
    ADVISE SYNC-FIRST errno=14
    ADVISE SYNC-LAST errno=14
    ADVISE SYNC-WRITE-ALL errno=14

So with the base shifted by one page the READ returns page 1, the
WRITE and the fetch-and-add change page 1, and the last page cannot
be reached. With the base 0 every remote access fails.

With the patch, odp-shifted and odp-zero print what the pinned MR and
odp-unshifted print on both kernels:

    READ-FIRST DATA first=11 last=11 rc=0
    WRITE-FIRST DATA page0=5a page1=22 rc=0
    READ-LAST DATA first=22 last=22 rc=0
    ATOMIC-FIRST DATA fetched=11 page0=12 page1=22 rc=0
    ATOMIC-ONLY DATA fetched=11 page0=12 page1=22 rc=0
    ADVISE SYNC-FIRST errno=0
    ADVISE SYNC-LAST errno=0
    ADVISE SYNC-WRITE-ALL errno=0

Two lines are the same on both kernels in every ODP mode: "ADVISE
ASYNC-LAST errno=0" (the result of the queued work is not returned)
and "ADVISE SYNC-PAST-END errno=14" (16 bytes one MR length past the
base; with the patch the new mr_check_range() call refuses it).

The programs were written with the help of an AI coding assistant.

Thanks,
Yifan

==== rxe_odp_iova.c ====
// SPDX-License-Identifier: MIT
#include <infiniband/verbs.h>
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

static void die(const char *s)
{
	perror(s);
	exit(2);
}

static double now(void)
{
	struct timespec ts;

	clock_gettime(CLOCK_MONOTONIC, &ts);
	return ts.tv_sec + ts.tv_nsec * 1e-9;
}

static int get_gid(struct ibv_context *ctx, union ibv_gid *gid)
{
	struct ibv_port_attr port;
	int i;

	if (ibv_query_port(ctx, 1, &port))
		die("ibv_query_port");
	for (i = 0; i < port.gid_tbl_len; i++) {
		if (ibv_query_gid(ctx, 1, i, gid))
			continue;
		if (gid->raw[10] == 0xff && gid->raw[11] == 0xff &&
		    gid->raw[12] == 10 && gid->raw[13] == 91 &&
		    gid->raw[14] == 0 && gid->raw[15] == 1)
			return i;
	}
	fputs("GID for 10.91.0.1 absent\n", stderr);
	exit(2);
}

static struct ibv_qp *make_qp(struct ibv_pd *pd, struct ibv_cq *cq)
{
	struct ibv_qp_init_attr init = {
		.send_cq = cq, .recv_cq = cq, .qp_type = IBV_QPT_RC,
		.cap = { .max_send_wr = 8, .max_recv_wr = 8,
			 .max_send_sge = 1, .max_recv_sge = 1 },
	};
	struct ibv_qp_attr a = {
		.qp_state = IBV_QPS_INIT, .pkey_index = 0, .port_num = 1,
		.qp_access_flags = IBV_ACCESS_REMOTE_READ |
			IBV_ACCESS_REMOTE_WRITE | IBV_ACCESS_REMOTE_ATOMIC,
	};
	struct ibv_qp *qp = ibv_create_qp(pd, &init);

	if (!qp)
		die("ibv_create_qp");
	if (ibv_modify_qp(qp, &a, IBV_QP_STATE | IBV_QP_PKEY_INDEX |
			  IBV_QP_PORT | IBV_QP_ACCESS_FLAGS))
		die("ibv_modify_qp INIT");
	return qp;
}

static void connect_qp(struct ibv_qp *qp, struct ibv_qp *other,
		       union ibv_gid gid, int gid_idx)
{
	struct ibv_qp_attr a = {
		.qp_state = IBV_QPS_RTR, .path_mtu = IBV_MTU_256,
		.dest_qp_num = other->qp_num, .rq_psn = 0,
		.max_dest_rd_atomic = 1, .min_rnr_timer = 12,
		.ah_attr = { .is_global = 1, .port_num = 1,
			     .grh = { .dgid = gid, .sgid_index = gid_idx,
				      .hop_limit = 64 } },
	};

	if (ibv_modify_qp(qp, &a, IBV_QP_STATE | IBV_QP_AV |
			  IBV_QP_PATH_MTU | IBV_QP_DEST_QPN | IBV_QP_RQ_PSN |
			  IBV_QP_MAX_DEST_RD_ATOMIC | IBV_QP_MIN_RNR_TIMER))
		die("ibv_modify_qp RTR");
	memset(&a, 0, sizeof(a));
	a.qp_state = IBV_QPS_RTS;
	a.timeout = 14;
	a.retry_cnt = 7;
	a.rnr_retry = 7;
	a.sq_psn = 0;
	a.max_rd_atomic = 1;
	if (ibv_modify_qp(qp, &a, IBV_QP_STATE | IBV_QP_TIMEOUT |
			  IBV_QP_RETRY_CNT | IBV_QP_RNR_RETRY | IBV_QP_SQ_PSN |
			  IBV_QP_MAX_QP_RD_ATOMIC))
		die("ibv_modify_qp RTS");
}

static int atomic_op(struct ibv_qp *requester, struct ibv_cq *cq,
		     struct ibv_mr *local, uint8_t *buf, uint64_t remote,
		     uint32_t rkey, uint64_t id, const char *label)
{
	struct ibv_send_wr wr = { .wr_id = id,
		.opcode = IBV_WR_ATOMIC_FETCH_AND_ADD,
		.send_flags = IBV_SEND_SIGNALED };
	struct ibv_send_wr *bad = NULL;
	struct ibv_sge sge = { .addr = (uintptr_t)buf,
		.length = 8, .lkey = local->lkey };
	struct ibv_wc wc;
	double start;
	int n, ret;

	wr.sg_list = &sge;
	wr.num_sge = 1;
	wr.wr.atomic.remote_addr = remote;
	wr.wr.atomic.rkey = rkey;
	wr.wr.atomic.compare_add = 1;
	ret = ibv_post_send(requester, &wr, &bad);
	printf("%s POST rc=%d remote=%#" PRIx64 "\n", label, ret, remote);
	if (ret)
		return ret;
	start = now();
	for (;;) {
		n = ibv_poll_cq(cq, 1, &wc);
		if (n < 0)
			die("ibv_poll_cq");
		if (n)
			break;
		if (now() - start > 10) {
			printf("%s TIMEOUT\n", label);
			return -1;
		}
	}
	printf("%s CQ id=%" PRIu64 " status=%s(%d)\n", label, wc.wr_id,
	       ibv_wc_status_str(wc.status), wc.status);
	if (wc.wr_id != id)
		return -2;
	return wc.status;
}

static int remote_op(struct ibv_qp *requester, struct ibv_cq *cq,
		     struct ibv_mr *local, uint8_t *buf, uint64_t remote,
		     uint32_t rkey, enum ibv_wr_opcode opcode,
		     uint64_t id, const char *label)
{
	struct ibv_send_wr wr = { .wr_id = id, .opcode = opcode,
		.send_flags = IBV_SEND_SIGNALED };
	struct ibv_send_wr *bad = NULL;
	struct ibv_sge sge = { .addr = (uintptr_t)buf,
		.length = 16, .lkey = local->lkey };
	struct ibv_wc wc;
	double start;
	int n, ret;

	wr.sg_list = &sge;
	wr.num_sge = 1;
	wr.wr.rdma.remote_addr = remote;
	wr.wr.rdma.rkey = rkey;
	ret = ibv_post_send(requester, &wr, &bad);
	printf("%s POST rc=%d remote=%#" PRIx64 "\n", label, ret, remote);
	if (ret)
		return ret;
	start = now();
	for (;;) {
		n = ibv_poll_cq(cq, 1, &wc);
		if (n < 0)
			die("ibv_poll_cq");
		if (n)
			break;
		if (now() - start > 10) {
			printf("%s TIMEOUT\n", label);
			return -1;
		}
	}
	printf("%s CQ id=%" PRIu64 " status=%s(%d) opcode=%d\n",
	       label, wc.wr_id, ibv_wc_status_str(wc.status),
	       wc.status, wc.opcode);
	if (wc.wr_id != id)
		return -2;
	return wc.status;
}

int main(int argc, char **argv)
{
	const char *mode = argc > 1 ? argv[1] : "odp-shifted";
	int atomic_only = argc > 2 && !strcmp(argv[2], "atomic-only");
	struct ibv_device **devs = ibv_get_device_list(NULL);
	struct ibv_context *ctx = NULL;
	struct ibv_pd *pd;
	struct ibv_cq *cq;
	struct ibv_qp *owner, *requester;
	struct ibv_mr *remote_mr, *local_mr;
	union ibv_gid gid;
	uint8_t *pages, *buf;
	uint64_t hca_va;
	int gid_idx, i, access, odp, shifted, zero, rc;

	if (!devs)
		die("ibv_get_device_list");
	for (i = 0; devs[i]; i++) {
		if (!strcmp(ibv_get_device_name(devs[i]), "rxe0")) {
			ctx = ibv_open_device(devs[i]);
			break;
		}
	}
	if (!ctx)
		die("ibv_open_device rxe0");
	odp = strstr(mode, "odp-") == mode;
	shifted = !strcmp(mode, "normal-shifted") ||
		  !strcmp(mode, "odp-shifted");
	zero = !strcmp(mode, "odp-zero");
	if (!odp && strstr(mode, "normal-") != mode)
		return 2;
	pd = ibv_alloc_pd(ctx);
	if (!pd)
		die("ibv_alloc_pd");
	cq = ibv_create_cq(ctx, 16, NULL, NULL, 0);
	if (!cq)
		die("ibv_create_cq");
	gid_idx = get_gid(ctx, &gid);
	owner = make_qp(pd, cq);
	requester = make_qp(pd, cq);
	connect_qp(owner, requester, gid, gid_idx);
	connect_qp(requester, owner, gid, gid_idx);
	if (posix_memalign((void **)&pages, 4096, 8192) ||
	    posix_memalign((void **)&buf, 4096, 4096))
		die("posix_memalign");
	memset(pages, 0x11, 4096);
	memset(pages + 4096, 0x22, 4096);
	memset(buf, 0, 4096);
	hca_va = zero ? 0 : (uintptr_t)pages + (shifted ? 4096 : 0);
	access = IBV_ACCESS_LOCAL_WRITE | IBV_ACCESS_REMOTE_READ |
		 IBV_ACCESS_REMOTE_WRITE | IBV_ACCESS_REMOTE_ATOMIC |
		 (odp ? IBV_ACCESS_ON_DEMAND : 0);
	remote_mr = ibv_reg_mr_iova(pd, pages, 8192, hca_va, access);
	if (!remote_mr)
		die("ibv_reg_mr_iova remote");
	local_mr = ibv_reg_mr(pd, buf, 4096, IBV_ACCESS_LOCAL_WRITE);
	if (!local_mr)
		die("ibv_reg_mr local");
	printf("MODE%s %s start=%#" PRIxPTR " hca_va=%#" PRIx64
	       " rkey=%#x owner=%u requester=%u\n",
	       atomic_only ? "-ATOMIC" : "", mode,
	       (uintptr_t)pages, hca_va, remote_mr->rkey,
	       owner->qp_num, requester->qp_num);
	if (atomic_only) {
		memset(buf, 0, 8);
		rc = atomic_op(requester, cq, local_mr, buf, hca_va,
			       remote_mr->rkey, 4, "ATOMIC-ONLY");
		printf("ATOMIC-ONLY DATA fetched=%02x page0=%02x page1=%02x"
		       " rc=%d\n", buf[0], pages[0], pages[4096], rc);
		printf("TEST END mode=%s\n", mode);
		return 0;
	}
	if (odp && !atomic_only) {
		struct ibv_sge prefetch = {
			.addr = hca_va, .length = 16,
			.lkey = remote_mr->lkey,
		};

		rc = ibv_advise_mr(pd, IBV_ADVISE_MR_ADVICE_PREFETCH,
				   IBV_ADVISE_MR_FLAG_FLUSH, &prefetch, 1);
		printf("PREFETCH-SYNC-FIRST rc=%d\n", rc);
		prefetch.addr += 4096;
		rc = ibv_advise_mr(pd, IBV_ADVISE_MR_ADVICE_PREFETCH,
				   IBV_ADVISE_MR_FLAG_FLUSH, &prefetch, 1);
		printf("PREFETCH-SYNC-LAST rc=%d\n", rc);
		rc = ibv_advise_mr(pd, IBV_ADVISE_MR_ADVICE_PREFETCH,
				   0, &prefetch, 1);
		printf("PREFETCH-ASYNC-LAST rc=%d\n", rc);
	}
	rc = remote_op(requester, cq, local_mr, buf, hca_va,
		       remote_mr->rkey, IBV_WR_RDMA_READ, 1, "READ-FIRST");
	printf("READ-FIRST DATA first=%02x last=%02x rc=%d\n",
	       buf[0], buf[15], rc);
	memset(buf, 0x5a, 16);
	rc = remote_op(requester, cq, local_mr, buf, hca_va,
		       remote_mr->rkey, IBV_WR_RDMA_WRITE, 2, "WRITE-FIRST");
	printf("WRITE-FIRST DATA page0=%02x page1=%02x rc=%d\n",
	       pages[0], pages[4096], rc);
	memset(buf, 0, 16);
	rc = remote_op(requester, cq, local_mr, buf, hca_va + 4096,
		       remote_mr->rkey, IBV_WR_RDMA_READ, 3, "READ-LAST");
	printf("READ-LAST DATA first=%02x last=%02x rc=%d\n",
	       buf[0], buf[15], rc);
	memset(pages, 0, 8);
	memset(pages + 4096, 0, 8);
	pages[0] = 0x11;
	pages[4096] = 0x22;
	memset(buf, 0, 8);
	rc = atomic_op(requester, cq, local_mr, buf, hca_va,
		       remote_mr->rkey, 4, "ATOMIC-FIRST");
	printf("ATOMIC-FIRST DATA fetched=%02x page0=%02x page1=%02x rc=%d\n",
	       buf[0], pages[0], pages[4096], rc);
	printf("TEST END mode=%s\n", mode);
	return 0;
}
==== advise_ioctl.c ====
// SPDX-License-Identifier: MIT
/*
 * Prefetch an ODP MR through the uverbs ADVISE_MR ioctl.
 *
 * rdma-core 50.0 has no advise_mr entry in its RXE provider, so
 * ibv_advise_mr() returns EOPNOTSUPP before the kernel is reached. This
 * program builds the same ioctl itself and sends it on the context's
 * command file descriptor.
 */
#include <errno.h>
#include <infiniband/verbs.h>
#include <inttypes.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/ioctl.h>
#include <rdma/ib_user_ioctl_cmds.h>
#include <rdma/ib_user_ioctl_verbs.h>
#include <rdma/ib_user_verbs.h>
#include <rdma/rdma_user_ioctl_cmds.h>

static void die(const char *s)
{
	perror(s);
	exit(2);
}

static int advise(struct ibv_context *ctx, uint32_t pd_handle,
		  uint32_t advice, uint32_t flags, uint64_t addr,
		  uint32_t length, uint32_t lkey)
{
	struct {
		struct ib_uverbs_ioctl_hdr hdr;
		struct ib_uverbs_attr attrs[4];
	} cmd = {};
	struct ib_uverbs_sge sge = {
		.addr = addr, .length = length, .lkey = lkey,
	};

	cmd.hdr.length = sizeof(cmd);
	cmd.hdr.object_id = UVERBS_OBJECT_MR;
	cmd.hdr.method_id = UVERBS_METHOD_ADVISE_MR;
	cmd.hdr.num_attrs = 4;
	cmd.hdr.driver_id = RDMA_DRIVER_RXE;
	cmd.attrs[0].attr_id = UVERBS_ATTR_ADVISE_MR_PD_HANDLE;
	cmd.attrs[0].flags = UVERBS_ATTR_F_MANDATORY;
	cmd.attrs[0].data = pd_handle;
	cmd.attrs[1].attr_id = UVERBS_ATTR_ADVISE_MR_ADVICE;
	cmd.attrs[1].flags = UVERBS_ATTR_F_MANDATORY;
	cmd.attrs[1].len = sizeof(uint64_t);
	cmd.attrs[1].data = advice;
	cmd.attrs[2].attr_id = UVERBS_ATTR_ADVISE_MR_FLAGS;
	cmd.attrs[2].flags = UVERBS_ATTR_F_MANDATORY;
	cmd.attrs[2].len = sizeof(uint32_t);
	cmd.attrs[2].data = flags;
	cmd.attrs[3].attr_id = UVERBS_ATTR_ADVISE_MR_SGE_LIST;
	cmd.attrs[3].flags = UVERBS_ATTR_F_MANDATORY;
	cmd.attrs[3].len = sizeof(sge);
	cmd.attrs[3].data = (uintptr_t)&sge;
	if (ioctl(ctx->cmd_fd, RDMA_VERBS_IOCTL, &cmd))
		return errno;
	return 0;
}

int main(int argc, char **argv)
{
	const char *mode = argc > 1 ? argv[1] : "odp-shifted";
	struct ibv_device **devs = ibv_get_device_list(NULL);
	struct ibv_context *ctx = NULL;
	struct ibv_pd *pd;
	struct ibv_mr *mr;
	uint8_t *pages;
	uint64_t hca_va;
	int i, shifted, zero, access, rc;

	if (!devs)
		die("ibv_get_device_list");
	for (i = 0; devs[i]; i++) {
		if (!strcmp(ibv_get_device_name(devs[i]), "rxe0")) {
			ctx = ibv_open_device(devs[i]);
			break;
		}
	}
	if (!ctx)
		die("ibv_open_device rxe0");
	shifted = !strcmp(mode, "odp-shifted");
	zero = !strcmp(mode, "odp-zero");
	if (!shifted && !zero && strcmp(mode, "odp-unshifted"))
		return 2;
	pd = ibv_alloc_pd(ctx);
	if (!pd)
		die("ibv_alloc_pd");
	if (posix_memalign((void **)&pages, 4096, 8192))
		die("posix_memalign");
	memset(pages, 0x11, 4096);
	memset(pages + 4096, 0x22, 4096);
	hca_va = zero ? 0 : (uintptr_t)pages + (shifted ? 4096 : 0);
	access = IBV_ACCESS_LOCAL_WRITE | IBV_ACCESS_REMOTE_READ |
		 IBV_ACCESS_REMOTE_WRITE | IBV_ACCESS_ON_DEMAND;
	mr = ibv_reg_mr_iova(pd, pages, 8192, hca_va, access);
	if (!mr)
		die("ibv_reg_mr_iova");
	printf("ADVISE MODE %s start=%#" PRIxPTR " hca_va=%#" PRIx64
	       " lkey=%#x pd=%u\n", mode, (uintptr_t)pages, hca_va,
	       mr->lkey, pd->handle);
	rc = advise(ctx, pd->handle, IB_UVERBS_ADVISE_MR_ADVICE_PREFETCH,
		    IB_UVERBS_ADVISE_MR_FLAG_FLUSH, hca_va, 16, mr->lkey);
	printf("ADVISE SYNC-FIRST errno=%d\n", rc);
	rc = advise(ctx, pd->handle, IB_UVERBS_ADVISE_MR_ADVICE_PREFETCH,
		    IB_UVERBS_ADVISE_MR_FLAG_FLUSH, hca_va + 4096, 16,
		    mr->lkey);
	printf("ADVISE SYNC-LAST errno=%d\n", rc);
	rc = advise(ctx, pd->handle,
		    IB_UVERBS_ADVISE_MR_ADVICE_PREFETCH_WRITE,
		    IB_UVERBS_ADVISE_MR_FLAG_FLUSH, hca_va, 8192, mr->lkey);
	printf("ADVISE SYNC-WRITE-ALL errno=%d\n", rc);
	rc = advise(ctx, pd->handle, IB_UVERBS_ADVISE_MR_ADVICE_PREFETCH,
		    0, hca_va + 4096, 16, mr->lkey);
	printf("ADVISE ASYNC-LAST errno=%d\n", rc);
	rc = advise(ctx, pd->handle, IB_UVERBS_ADVISE_MR_ADVICE_PREFETCH,
		    IB_UVERBS_ADVISE_MR_FLAG_FLUSH, hca_va + 8192, 16,
		    mr->lkey);
	printf("ADVISE SYNC-PAST-END errno=%d\n", rc);
	printf("ADVISE END mode=%s\n", mode);
	return 0;
}
==== end ====
