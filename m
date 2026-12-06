Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796541703;
	b=l6yeEAFY/5qPH2tIeUIbwqx6VkNlkayq5KRItSwb6m92X3oSbzVM/cyAlNW8JSor3khk
	 zJ0h5wZZdswduEIW5r4CVtF3NwnCufTUMHOxLM6rvpn8aPo017HKAarakDTAnHWPdgjDb
	 5y4twIRPQZEP/CCG4lQBw9pTKHQN66pMdk0cbVmW9PChrTccceAqsDYPGhz29YD6E+TD8
	 Mjhh49LIBnDxvxD96x/+ieDt1r/XbJA226UKCpRoUIoGrjE8SVhcyrZJBHoqqtMATcXzz
	 o8LUD5HUJevnhi8nqMny9a2pFpEF+teQ/HFe1pli2sF8ehnSX3Ra/88fq+YtyIxryKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541703;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=740/roS9uUx8rrAyufvxay/gAHSSiHYd3eIXWKd57BA=;
	b=lzBgeGRx6+nCoWsXpq0NiRxVrGndVj9ySibRu6HKiLyKla6kzZlvb22BQtw30ljqSR9h
	 N3AIcougwREo6+2jAXtfploCibKNFJpVsYHxv4/AsrNfpxGdvGUF56nkHG2kxBHAfRrx9
	 lFy8Q6WRgW3vZuirpXQ/RHkk4Qy04VngqUdrl1DE6twJdvlPghm6u8q1/JjJ/80mvqmMQ
	 GJSwrMrLkSmLcqg1OIeTUARzUnxtJ8xNHIMLpByckVHWGZXPyZpt/L30XkFQNpB7Cg15y
	 IDDuTrZksaTzTMBw5baMsWzwZdpIo0KXUyJKUYU1bZ45P/1rlLXHECzr9FRhePNQ3BA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l96uC3zM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1161606A6A0;
	Sun,  6 Dec 2026 07:21:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l96uC3zM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796541703;
	b=22Fx2tLXRic1iShsFug/jiF6Rw19ReE/LPTo3r7LZ03Z3uMqZZR7BRlOUWQ8TcQXrWep
	 EjbQk+VWEcwm7VvHwf8BJxGoaXSvFzxnE/dloKtlHSy3ITEzY4361sBU5OFONwDYJ7T60
	 vW9jCmrAuEmARAM5IMevUj1OZlNBuB9vQ0eHEcmEr2XqxMryVqiiyw0qftupOEjEpWLCr
	 kwfLSyKkMN+RK6sUjxhd/DJ3wVpVND4Cq6eLsBwKvKFmZa7zPh9HJQhtdyVsAA8o051Fo
	 /QQwGp1ziQaefZwL7KYvLkHypES0dRVsGcxIx/khEg4eakk3u+PsPV55ZkJHKin5n7g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796541703;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=740/roS9uUx8rrAyufvxay/gAHSSiHYd3eIXWKd57BA=;
	b=Zo7GlcfNoa2ulOPxgnggppsMk4bg50LQOWztvAflC61Lt73ufGFqQtmo2sBmAdSSlSF8
	 1cPYMSJtF1EMZapCf77++Zzerk50PcFgyoUwlVaXcHpHLnXSq2sE/rv9yHIK/Mg9yWxrz
	 1fC9ATtY2P7e8fA9aEh1iaKb/mn/l7fuKT6F6K7LEOu2Pb+WqIRnrS3bUSFsJ0z5ZEpBG
	 ll7u/jjHBS9d5NyeDUKTk8twYe/URTpugJUIt1/Hdu777HAK0ENiEHTaKYVD/tExUD/jx
	 ZyskW2mZYCNB/FlhcqzrBzF0n4E1ssBor7PZ0OFxjhny0YdirjH7At3TspsdjWLYzsw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BE25B1F00A14;
	Sun,  6 Dec 2026 07:21:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541703;
	bh=740/roS9uUx8rrAyufvxay/gAHSSiHYd3eIXWKd57BA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=l96uC3zMFFJ9tgZq/uFnEvG6d2DlgyIkpENueOICRwREK3e48sEP73XaAiV24feuF
	 pYpWviLHLyx+WwaOh6E5qTGs2xcjnMgA8ij2naylEmJnvbqU18mlj3Eg5GFBpVq8XZ
	 gQ4SCuAzoOzu+sSNMxPfL9jLHu5M1/pZZlz7mw9GAP+oJC/AIlHJOEtiz/jXvHQIKg
	 HFZ5GeUrnwpW/hnLBwfc2x6bEcXL/Aai8HtJvmOMgHQXQh8nxD+180QX9Kjo0vD4N4
	 Dq61nCp8SHzTBgvJTCaacw1uRUKToBpV0lYhKXZXdh6opUGJEBOP981decqr505Aou
	 /pLTIrAgh68qA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 71E0D506AA;
	Sun,  6 Dec 2026 07:21:41 +0000 (UTC)
From: Bryam Vargas via B4 Relay <devnull+hexlabsecurity.proton.me@kernel.org>
Date: Sun, 06 Dec 2026 02:21:46 -0500
Subject: [PATCH net v4 8/8] net/smc: switch the cursors of a connection in
 SMC_APPCLOSEWAIT1
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-b4-disp-7aa83bc6-v4-8-90de285008a0@proton.me>
References: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
In-Reply-To: <20261206-b4-disp-7aa83bc6-v4-0-90de285008a0@proton.me>
To: "D. Wythe" <alibuda@linux.alibaba.com>, Paolo Abeni <pabeni@redhat.com>, 
 "David S. Miller" <davem@davemloft.net>, 
 Dust Li <dust.li@linux.alibaba.com>, Jakub Kicinski <kuba@kernel.org>, 
 Sidraya Jayagond <sidraya@linux.ibm.com>, 
 Willem de Bruijn <willemb@google.com>, 
 Mahanta Jambigi <mjambigi@linux.ibm.com>, 
 Eric Dumazet <edumazet@kernel.org>
Cc: Simon Horman <horms@kernel.org>, Ursula Braun <ubraun@linux.ibm.com>, 
 netdev@vger.kernel.org, Stefan Raspl <raspl@linux.ibm.com>, 
 Wen Gu <guwen@linux.alibaba.com>, 
 Guangguan Wang <guangguan.wang@linux.alibaba.com>, 
 Tony Lu <tonylu@linux.alibaba.com>, linux-rdma@vger.kernel.org, 
 Wenjia Zhang <wenjia@linux.ibm.com>, Hidayath Khan <hidayath@linux.ibm.com>, 
 linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796541699; l=2667;
 i=hexlabsecurity@proton.me; s=default; h=from:subject:message-id;
 bh=x9ro8MF97SaDUvqhKDYjB+q81zrFqUlHdUKuhG42+ww=;
 b=LzHgbh1+tW3MQ4MRb+67ZElBQX6zX+44nF5Yn20LV62bkyighEgHa0YHB+gdsTfnSrdTe60oL
 Vbqb35ajNyZDvOl8XEyZ+EN3AxnLNgtaNRsZJzEKzfYeeHLxKD+Dt26
X-Developer-Key: i=hexlabsecurity@proton.me; a=ed25519;
 pk=xw1AhCtQdvuoQc+bOQIYy9o8G++cp4/VniI2G/tc3G8=
X-Endpoint-Received: by B4 Relay for hexlabsecurity@proton.me/default with
 auth_id=893
X-Original-From: Bryam Vargas <hexlabsecurity@proton.me>
Reply-To: hexlabsecurity@proton.me
Content-Transfer-Encoding: 7bit

From: Bryam Vargas <hexlabsecurity@proton.me>

smc_switch_conns() moves a connection to the new link without
smc_switch_cursor() if its state is on a list of closing states.
SMC_APPCLOSEWAIT1 is on that list, but data can still be sent in that
state: smc_sendmsg() takes it while the peer has only shut down its
write side, and data already queued goes out after the peer's close as
well. Writes that were in flight on the old link are not sent again, and
no failover validation message is sent; RFC 7609 section 4.6 requires
both when a connection changes links.

The connection's switch generation is not bumped either. So a
completion that the old link delivers late is only ordered against
tx_curs_fin, and that order comes from the u16 wrap. Once tx_curs_fin
is more than 32768 wraps ahead of that completion's cursor, the
completion reads as ahead of tx_curs_fin and is credited. sndbuf_space
can then go past the send buffer size.

Take SMC_APPCLOSEWAIT1 out of the list, so that the connection is
switched like one in SMC_ACTIVE. As with SMC_ACTIVE, the switch can
wait for a free slot after it drops conns_lock. While the link group
is listed, a close() that meanwhile frees the connection waits in
smcr_buf_unuse(). It waits there for the LLC flow that the switch runs
in, if any, and for llc_conf_mutex. Every caller of smc_switch_conns()
holds llc_conf_mutex.

Fixes: c6f02ebeea3a ("net/smc: switch connections to alternate link")
Closes: https://lore.kernel.org/all/sashiko-outbox-249474@kernel.org/
Suggested-by: Sidraya Jayagond <sidraya@linux.ibm.com>
Cc: stable@vger.kernel.org # depends on "net/smc: do not credit stale CDC completions after a link switch"
Signed-off-by: Bryam Vargas <hexlabsecurity@proton.me>
---
 net/smc/smc_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_core.c b/net/smc/smc_core.c
index a32f676b19f8..a4783d73bd37 100644
--- a/net/smc/smc_core.c
+++ b/net/smc/smc_core.c
@@ -1165,11 +1165,13 @@ struct smc_link *smc_switch_conns(struct smc_link_group *lgr,
 		/* conn->lnk not yet set in SMC_INIT state */
 		if (smc->sk.sk_state == SMC_INIT)
 			continue;
+		/* not SMC_APPCLOSEWAIT1: data can still be sent there,
+		 * see smc_tx_sendmsg() and smc_tx_sndbuf_nonempty()
+		 */
 		if (smc->sk.sk_state == SMC_CLOSED ||
 		    smc->sk.sk_state == SMC_PEERCLOSEWAIT1 ||
 		    smc->sk.sk_state == SMC_PEERCLOSEWAIT2 ||
 		    smc->sk.sk_state == SMC_APPFINCLOSEWAIT ||
-		    smc->sk.sk_state == SMC_APPCLOSEWAIT1 ||
 		    smc->sk.sk_state == SMC_APPCLOSEWAIT2 ||
 		    smc->sk.sk_state == SMC_PEERFINCLOSEWAIT ||
 		    smc->sk.sk_state == SMC_PEERABORTWAIT ||

-- 
2.56.1


