Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797774586;
	b=K3x9EFLcusa0QJ1WOEcW0qeLy5KoJvXliB6b03sNMuOX5O2Vk4wIyTqIiwOcxq2YB7oJ
	 djE895T25x5ZKwq0pGQy2RbxwxKLBiICPe0p85rOfGkZspjJH/D9OSVmseANfKk4tre87
	 3wXpaBOiRYR1u2oksCpnrFqsx/qt8BM44DY/nCEx/BtaKAVPOhT250szZxoT2DSvY4KZy
	 OPqiOmx6LVO0hMMcjjsUlSRZtHYaJZhmQmrprmW47tBso+06sh1CSAazB4b5GOR2amKZL
	 +CbvZNCGJbbwoSbyl89IDvswA9FgS5zRKtq3hLUkqRY7YBDzSS47uWTWU4Zyu/F6TVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797774586;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=Qqs2T5Rvd256/5zFV/vLVZKHhGGAzd6wUganz6s12YU=;
	b=xQH25o29GnFKwBAOXm4l22+uDR21JWY+rUr5ErPHHfr4Gc72Yx75/eeS263ibAgkE/P8
	 UZSgoz4R4BhJ88hsVt6nZ4BfQRNTUm7bLk3EKJOVVwmMMpLdtuQ3CH9fYkVEvJ760ivpi
	 r74UB7z5VIbtGJrti224M9gp3hNgxBMAUyDqTFJKhwtT0D7JBH77ByCQ3hc5KRDISYuFv
	 wZdJoGGe7drY4hQkuGbZVX9U/hJHYEBU7npGXvfr9/TAVfC+2wq84i2/cmuYDVSi6tBCc
	 lvwsGs2UxdCi1D1nDN1oDf15pe6XzMN6H9icXdFWJeiiAnXqm1g2Z8k/yGFyXkMDvYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaIr4PTQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24647606A31A;
	Sun, 20 Dec 2026 13:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jaIr4PTQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44FE41F000D9;
	Sun, 20 Dec 2026 13:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797774586;
	bh=Qqs2T5Rvd256/5zFV/vLVZKHhGGAzd6wUganz6s12YU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=jaIr4PTQbGpOqqKIiPxksuDYQZni4MCYy/4RGQZnVbR6adiwrowTeublgROCZXIjt
	 v1Wws0lKx28JJb6utTQy+P4NphaOpuVQ0m9fjtb74Sez2g5Ih1NHYeTDa+8xyRKuLB
	 nDEJHMNTVivW66tBbMHfnNtYcGUqAqJ3uLyFmq1aRp4EcIU+MfPHMLlNtrrrJOti30
	 ZNjTRW6JvinZROcNglf8aWVOZEvqTMA4lpMcfE1jnii1XfA35XIBj3UuMXwpU/P4b6
	 MThv6n5hsMFlWUQlkoEBgC5/3GYuOUwZXGVdpBlvqAl8yccYNabwaAvXAPdPD+vLLT
	 ALpQUza0e/n8Q==
From: Leon Romanovsky <leon@kernel.org>
To: jgg@ziepe.ca, Abhijit Gangurde <abhijit.gangurde@amd.com>
Cc: allen.hubbe@amd.com, nikhil.agarwal@amd.com, linux-rdma@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261218114900.3835251-1-abhijit.gangurde@amd.com>
References: <20261218114900.3835251-1-abhijit.gangurde@amd.com>
Subject: Re: [PATCH for-next v1 1/4] RDMA/ionic: Destroy admin CQ before
 freeing its adminq
Message-Id: <179777458126.76146.10281676403130202387.b4-ty@b4>
Date: Sun, 20 Dec 2026 15:49:41 +0200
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


On Fri, 18 Dec 2026 17:18:57 +0530, Abhijit Gangurde wrote:
> ionic_destroy_rdma_admin() frees each adminq and only then destroys its
> completion queue. The admin CQ uses the adminq as its handler context,
> and it stays in cq_tbl until ionic_pre_destroy_cq_cmd() erases it. The
> EQs and their interrupts are torn down after all the adminqs, so they
> are still live in between.
> 
> An EQ event for the admin CQ in that window reaches ionic_cq_event(),
> which finds the CQ and calls ionic_rdma_admincq_comp() or
> ionic_rdma_admincq_event() with the freed adminq. The reference taken
> on the CQ keeps only the CQ alive, not the adminq.
> 
> [...]

Applied, thanks!

[1/4] RDMA/ionic: Destroy admin CQ before freeing its adminq
      https://git.kernel.org/rdma/rdma/c/d3399571f4d636
[2/4] RDMA/ionic: Wait for in-progress reset when killing admin
      https://git.kernel.org/rdma/rdma/c/b4bdd494dd8753
[3/4] RDMA/ionic: Unlink flushed QPs and CQs before dropping the reference
      https://git.kernel.org/rdma/rdma/c/70a855319a1abe
[4/4] RDMA/ionic: Cancel the EQ work instead of flushing it
      https://git.kernel.org/rdma/rdma/c/44b594ebb2d78b

Best regards,
-- 
Leon Romanovsky <leon@kernel.org>

