Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.27.60.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502200;
	b=m/GJ68/dNOz7G4y2AfyK+OSbTQPvcr+VP7qPLQOHu7GGIy2/E9TonLddp2hiT6L+9mLR
	 FwKwesRGFRTW0iswPrhR06JJMPyroOf86c+G1MMQ1DGzoKf/leURlDsFXEtnpWDhKaxub
	 WUEQv4mEUv2N8SwwgXszeXT6kNllR2ji9z5PTXWdFxQweZna1jMnQX2npWPMh6ti/I2NZ
	 7/8QItFK2Vv33jeaxHATAUqujpwY4E8Zbc919wQ9NjOUGN9lmokwEc8AuuROIypk7aBUt
	 cQqTqLW9FlIgsPwL8lufJW5NHj8yMv5XFKQaj/rEv7B0gfSBinu1sMIrDKR+SfM4nxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502200;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DNlu20V+N3xEa6jIQpQHr/HNwbhp7LnQsp1vh7iWVnU=;
	b=k6l0k3pdZOhuN3AFUhobev/0AtnW+eLtaG5u7/9g0ZcoPsVKR2/FvPT0qBltSAzZ7zbi
	 N5YkS98t50R+4ij5JVj42SCyc57wWjsOWVm4WsniIzxpp7NA/xw30F0PZBH2JEtdVlcnv
	 OjPxG+/5VXs0XKno5u0wIWOC6uNwij6XysaeURXPDj0s2mtr6k5jJwGcehsH2xsfHT86e
	 JyWdgsG1zOEywJsUPQaPHtYRCbbMqUz4ynl260fdZo5HffvTWN/1M6aUxYKmte161GRE5
	 xA53k4IwMMLDgqSzA4HAIzuhtvSw7CWCBjffJwaUjwWj+IqyeQJaTvkPS9U12vSTOJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corp.free.fr;
	spf=pass smtp.mailfrom=corp.free.fr;
	dkim=pass header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=RQE7e3oH;
	arc=none smtp.remote-ip=212.27.60.169
Received: from rcs.proxad.net (rcs.proxad.net [212.27.60.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38117606A329;
	Thu, 17 Dec 2026 10:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38117606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corp.free.fr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=corp.free.fr header.i=@corp.free.fr header.a=rsa-sha256 header.s=rcs header.b=RQE7e3oH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=corp.free.fr; s=rcs;
	t=1797502198; bh=CrM823LIiN2chQK3DRw35uuxYpOW5hXs5BEwn/k1Z2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=RQE7e3oH2pYwMqhLCVc3KyDZTJ+at3lh+de+3nQmIuHi2BtTq8wm4ZAn5k+bKma+B
	 yqO5+FD6kFAqMHVD2FNVMcU119I+KZJ9vXFgeYKum6w786AbSNwDYk4E2blP5l+rH4
	 pAgpQJrLaYX2CGFsvyp9x/2TllzsORVSF6weOElgjFSMu3snvpkiONu4Qp4itkRcsp
	 X6W1z4h/VydXpVFckZZoZkxnStg/pWrQnIFg823juhsM8kZpKd7jt++bUXYFIOfJcI
	 DuBfQ/5Uv0Qu9eVoaYrqJ6EWU99Z6rj8nLUOx6fuuND9mm2cJzWGxpv6MF20am1WKI
	 GE0EHcX28wwFA==
Received: from lnxos-dev.home (82-66-150-212.subs.proxad.net [82.66.150.212])
	by rcs.proxad.net (Postfix) with ESMTPSA id BD6EA44C0081;
	Thu, 17 Dec 2026 11:09:57 +0100 (CET)
From: Alexandre Cassen <acassen@corp.free.fr>
To: Saeed Mahameed <saeedm@nvidia.com>,
	Leon Romanovsky <leon@kernel.org>,
	Tariq Toukan <tariqt@nvidia.com>,
	Mark Bloch <mbloch@nvidia.com>,
	Jamal Hadi Salim <jhs@mojatatu.com>,
	Jiri Pirko <jiri@resnulli.us>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Jianbo Liu <jianbol@nvidia.com>,
	Donald Hunter <donald.hunter@gmail.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	David Ahern <dsahern@kernel.org>,
	Ido Schimmel <idosch@nvidia.com>,
	Shuah Khan <shuah@kernel.org>,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH net-next v6 1/7] net/sched: act_skbedit: check the control action of RX queue offload
Date: Thu, 17 Dec 2026 11:09:45 +0100
Message-ID: <20261217100953.1155893-2-acassen@corp.free.fr>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217100953.1155893-1-acassen@corp.free.fr>
References: <20261217100953.1155893-1-acassen@corp.free.fr>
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

On ingress, skbedit queue_mapping only runs in hardware. Drivers get the
queue but not the control action. This rule reports in_hw and still
delivers its packets to queue 1:

  tc filter add dev <dev> ingress protocol ip flower skip_sw \
      ip_proto udp dst_port 2152 \
      action skbedit queue_mapping 1 drop skip_sw

Refuse the action unless its control action is pipe (the default) or
pass. The check also covers ice, iavf, hns3 and octeontx2.

Check it in init, before "tc actions change" stores the control action.
The offload setup also runs when the qdisc goes away. A refusal there
would leave the rule in the device.

Suggested-by: Jianbo Liu <jianbol@nvidia.com>
Signed-off-by: Alexandre Cassen <acassen@corp.free.fr>
---
 net/sched/act_skbedit.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/sched/act_skbedit.c b/net/sched/act_skbedit.c
index 52e999b14284..5d24de668013 100644
--- a/net/sched/act_skbedit.c
+++ b/net/sched/act_skbedit.c
@@ -237,6 +237,16 @@ static int tcf_skbedit_init(struct net *net, struct nlattr *nla,
 			return -EEXIST;
 		}
 	}
+
+	/* Drivers never see the control action */
+	if (queue_mapping && is_tcf_skbedit_ingress((*a)->tcfa_flags) &&
+	    parm->action != TC_ACT_PIPE && parm->action != TC_ACT_OK) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "\"queue_mapping\" option on receive side only supports \"pipe\" and \"pass\" control actions");
+		err = -EOPNOTSUPP;
+		goto release_idr;
+	}
+
 	err = tcf_action_check_ctrlact(parm->action, tp, &goto_ch, extack);
 	if (err < 0)
 		goto release_idr;
-- 
2.43.0

