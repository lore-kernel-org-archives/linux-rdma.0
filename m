Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796270;
	b=dzudnPoF7AM3roKbGFe55Rvo2x/HP9GUJDLsVWMPSBLHZUFDP5ViiVuegjIQDrVq3XQj
	 TdMa0x7y3zl2LMKQu3CQnqm8fUqUQHuBA7KBu3XvHw1EunA+JpTaBbJGJm7ffa6LsrFjX
	 zto6jm809zQ+MT3aXvVBfif4B/dWWEGJBNW1bgcrCBcpzDajmOv9J/Axz4/pTDqzTIBcR
	 ZGGfpBJEzUKZoK0FfLJX2bMAa2UplTu1ElffcmkE7TUTaLcnNSg98kKdoJdTDRXWCtpD7
	 rnvjgiNAto3GFsSRRgiVXYLLSzSIB7qB6MNL4wn9ITZBd817V7QUa9yejFJ7Z3Bmeeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796270;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=YiuHY6LnFAwWCSqCsRlrZV217mZVleAgyXDgL6DxgbY=;
	b=TpwWgjVl2HMu73s3O+Y7oCXAQZJdwpU82edC1CjDkYlJ90PCN5TlTUuEaFRyu25gNN51
	 eseXUzFhkjDlJhnIR7tJ7VtDyfpXDtulo6eq7fZq7xFcmV3Sgccu+1Cq05BnWDPdonWcV
	 G0aJHo/lWtatR2f0/nWfItAC/lOI3Rm+a7Jy5V2mwmLeJ2eGr1s9CiHh/NfaPb5gIojrt
	 vP3ihZDOBg3WyY7xh97aGFTdXOsub/0u3L8ssmziLafdksPVvqgy1YVqAAQxaTDq3WNd2
	 9aVevqGScpZCqw+EyPNCFU/VXDDCsG0ukAK8nbqj19Rktbpd/CTNWRXht12zvQMXwlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYl0E1XZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27DDE606A31A;
	Sun, 20 Dec 2026 19:51:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bYl0E1XZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 133F71F000D9;
	Sun, 20 Dec 2026 19:51:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797796269;
	bh=YiuHY6LnFAwWCSqCsRlrZV217mZVleAgyXDgL6DxgbY=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=bYl0E1XZYUg9TRq4o1Ma98+h+LkzK2N+WMQzXVz4mxPTaPZZ2+qG4uWC2CxAmQNim
	 U2LDzAEsry8jadwEM47wjbS+f+L1yTfAi163bjP2D8M0vy/B35d03CufvNb+RIHSkV
	 Wezr/AfSWLxnWm7FpNQhXuOo8Lmkw55QQRPeVMcKML2uNEX68S+/GlXdLjudggrTxw
	 VEqVK0wH+VhILIX0uJldfI4opicwKem/PsHyu+micGL6bIdSttSdQhBDBSuYtfrVLT
	 0irxahF5vWpku2J8PpuNXY6mOrqq8hThuzKoGXoeNfRk1rZ7NzGn6O25JhYtNh2U4V
	 Acu7jxYKGJOPA==
From: Leon Romanovsky <leon@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>, 
 Peiyang He <peiyang_he@smail.nju.edu.cn>
Cc: linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org
In-Reply-To: <130365D408FB87E9+20261220121256.1723893-1-peiyang_he@smail.nju.edu.cn>
References: <130365D408FB87E9+20261220121256.1723893-1-peiyang_he@smail.nju.edu.cn>
Subject: Re: [PATCH rdma-rc v2] RDMA/iwcm: Prevent re-entry in iw_cm_accept
 and iw_cm_reject
Message-Id: <179779626595.133764.5756002401315202698.b4-ty@b4>
Date: Sun, 20 Dec 2026 21:51:05 +0200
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
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev-d2b70


On Sun, 20 Dec 2026 20:12:56 +0800, Peiyang He wrote:
> iw_cm_accept() leaves cm_id_priv->state in IW_CM_STATE_CONN_RECV until
> cm_conn_est_handler() asynchronously processes IW_CM_EVENT_ESTABLISHED,
> and both iw_cm_accept() and iw_cm_reject() set IWCM_F_CONNECT_WAIT
> before taking cm_id_priv->lock without checking whether an accept is
> already in flight. A second iw_cm_accept() or a subsequent
> iw_cm_reject() triggered from userspace (via ucma) before ESTABLISHED is
> handled passes the state check and invokes the provider's iw_accept() or
> iw_reject() on the already accepted connection. In siw, re-entering
> siw_accept() or calling siw_reject() after the CEP has moved out of
> SIW_EPSTATE_RECVD_MPAREQ drops two extra CEP references, causing
> siw_qp_cm_drop() to free the CEP and then write cep->state, resulting in
> a slab-use-after-free
> (found by our research tool built on top of Syzkaller):
> 
> [...]

Applied, thanks!

[1/1] RDMA/iwcm: Prevent re-entry in iw_cm_accept and iw_cm_reject
      https://git.kernel.org/rdma/rdma/c/3e89eb91d933d5

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

