Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969936;
	b=PjWSl91FVYMI+Vc5T4EAzs6xfrAVAx0Fgvm+sfkdm1z0FMd4BKspIsSwm4MvDMfRbUpb
	 ZOVkJqHYN24WY+gOzC5VNlYi0DILPxClN2gmU/Ka4GXSHRf1ui/KrYu88Jef9BVtO1tUy
	 xSQebyM2tQHjLyxUfrx3eA5qmD3OKvB2pJ+7znjrB8vlOnaMG/wDag+Lb4aNAixVVJGx8
	 lAOu44925zT1dKBbQCKoAgqbX3ngFQbhzkMvRBQXjqtVhw6FZYPTWa3F6oE4kyo8XglFY
	 57ta7rwUPIAdVTxueOx8XkBu+pHDJDet0asLjmfYytiwfyZxkbdepk247LVGmXSBAig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969936;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=XiEHwAnO4znb7JxBgZXB8VC0f2PeD6Ss0ulyI76cKHY=;
	b=DOU+Z/OWOh47TMngmy2M5/qMU2qd/OEOnKtqOmM2xq39Nj1STEWZYjccowWoZ+ZtLCJQ
	 ZTqEBHqXyQjamE3cIEV0jG9vVshQq0aAphC5vkIEMCXht6iN4VeN/w8UE9RRg2dIQHrTW
	 WkD6iEUR1sEqE2cRDYSTZMEXJ8btlIYl85KdhRqmc/naqL0TGm5E8fL0zUj+m8ydkvuhL
	 EzSi/1NQk5xEqG6j+JgbnHgsu9TmZZjhXsO4RdSSQV+hmBE+SXX/BSEa2qKJz8tRL0f50
	 ixfFaYq8+JmVGKMWZYz1x+9smmAhKdk2SH2HHElQmpbkkiA23DwjgzpG061+0OXSqFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZquAkS+A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E33AB606A69E;
	Fri, 11 Dec 2026 06:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZquAkS+A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F33801F0092B;
	Fri, 11 Dec 2026 06:18:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796969935;
	bh=XiEHwAnO4znb7JxBgZXB8VC0f2PeD6Ss0ulyI76cKHY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ZquAkS+A8TJrIxy4X42MRUpdI4yzOEjjk7VJG5FChRBV8O/IQXpWzQLKzQtU/qnqe
	 8LEcSpaxQ9FY7RpVonS0xvTIc7AzzOlGLfmWa/j4pqk106vDlIPaFJZRd9rdHoxLpO
	 aj8QafSVketOZz6Ak7PDq4eLENHmkdwj9cfpSdi+mWygaGWqZ4jvBA2bvDC++nlTQ8
	 oHkOp3zw05mNR8+f2JRSNvcXy+oLflF8PwJGi2dWnTp0gjd7KhGNUnWZwEQZ9HWTeW
	 gVMqYjob9OrO/KCwSKeSOHSKtq7n5puqvZvcUz0INcXpWFINFBxFY2+wwK6HYmC9MR
	 6b1B3KHB8VRrQ==
Subject:
 Re: [PATCH net-next v14 5/5] net: mana: use the reported HWC queue depth
From: netdev-bot+sashiko@kernel.org
To: weh@linux.microsoft.com
Cc: longli@kernel.org, kotaranov@microsoft.com, kuba@kernel.org,
 davem@davemloft.net, pabeni@redhat.com, edumazet@google.com,
 andrew+netdev@lunn.ch, jgg@ziepe.ca, leon@kernel.org, haiyangz@microsoft.com,
 wei.liu@kernel.org, decui@microsoft.com, shradhagupta@linux.microsoft.com,
 horms@kernel.org, ernis@linux.microsoft.com, stephen@networkplumber.org,
 netdev@vger.kernel.org, linux-rdma@vger.kernel.org,
 linux-hyperv@vger.kernel.org, linux-kernel@vger.kernel.org,
 gargaditya@linux.microsoft.com, kees+treewide@kernel.org, kees@kernel.org,
 mawasthi@linux.microsoft.com, weh@microsoft.com, edumazet@kernel.org
Date: Fri, 11 Dec 2026 06:18:53 +0000
Message-ID: <179696993353.3148.14612158623743931262@kernel.org>
In-Reply-To: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.5@linux.microsoft.com>
References: <hwc-v14.a50d19af5d5945c699eae0cbc4b94128.5@linux.microsoft.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-rdma@vger.kernel.org
List-Id: <linux-rdma.vger.kernel.org>
List-Post: <mailto:linux-rdma@vger.kernel.org>
List-Help: <mailto:linux-rdma+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rdma+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rdma+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rdma+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In drivers/net/ethernet/microsoft/mana/hw_channel.c, the two
  depth-one paths handle the PF's init report differently.

--

net: mana: use the reported HWC queue depth

The HWC now comes up at depth one. It is rebuilt at the PF-reported
queue depth only if that depth fits the fixed 4 KiB rings and the
reported message sizes match the bootstrap buffers. The patch also adds
per-direction message size limits, enforced at send time and used to
size GDMA and RDMA DMA region requests. If the rebuilt channel fails,
it falls back to a depth-one channel.

> diff --git a/drivers/net/ethernet/microsoft/mana/hw_channel.c b/drivers/net/ethernet/microsoft/mana/hw_channel.c
> index bf0d2ba43a186..3b3b06b5b8216 100644
> --- a/drivers/net/ethernet/microsoft/mana/hw_channel.c
> +++ b/drivers/net/ethernet/microsoft/mana/hw_channel.c

[ ... ]

> @@ -1115,32 +1166,178 @@ void mana_hwc_free_retained_channel(struct gdma_context *gc)
>  	gc->hwc.gdma_context = NULL;
>  }
>  
> -static int mana_hwc_create_bootstrap_channel(struct hw_channel_context *hwc)
> +static int
> +mana_hwc_validate_report(struct hw_channel_context *hwc,
> +			 const struct mana_hwc_init_report *report,
> +			 u32 expected_depth, bool check_depth,
> +			 bool require_exact_msg_sizes)
> +{
> +	if (!report->queue_depth || !report->max_req_msg_size ||
> +	    !report->max_resp_msg_size) {
> +		dev_err(hwc->dev,
> +			"HWC: invalid maxima depth=%u req=%u resp=%u\n",
> +			report->queue_depth, report->max_req_msg_size,
> +			report->max_resp_msg_size);
> +		return -EPROTO;
> +	}

[ ... ]

> +static int
> +mana_hwc_restore_bootstrap(struct hw_channel_context *hwc,
> +			   struct mana_hwc_init_report *report)
> +{
> +	int err;
> +
> +	err = mana_hwc_build_channel(hwc,
> +				     HW_CHANNEL_VF_BOOTSTRAP_QUEUE_DEPTH,
> +				     report);
> +	if (err)
>  		return err;
> -	}
>  
> -	err = mana_hwc_test_channel(hwc);
> +	err = mana_hwc_validate_report(hwc, report, 0, false, false);
>  	if (err)
> -		dev_err(hwc->dev, "Failed to test HWC: %d\n", err);
> +		return err;

[Severity: Medium]
Should this restore path handle an incomplete report the same way the
first bootstrap in mana_hwc_prepare_channel() does?

The first depth-one channel accepts a missing QUEUE_DEPTH. Depth 0
passes mana_hwc_depth_fits() and skips both rebuild branches. Missing
sizes are filled in:

mana_hwc_prepare_channel() {
    ...
	/* A missing limit leaves that bootstrap buffer's size in effect. */
	if (!report.max_req_msg_size)
		report.max_req_msg_size = HW_CHANNEL_MAX_REQUEST_SIZE;
	if (!report.max_resp_msg_size)
		report.max_resp_msg_size = HW_CHANNEL_MAX_RESPONSE_SIZE;
    ...
}

Here, mana_hwc_validate_report() rejects the same depth-one channel,
with the same bootstrap buffers, with -EPROTO if queue_depth,
max_req_msg_size or max_resp_msg_size is zero. No default is filled in
first.

mana_hwc_establish_channel() now resets hwc_init_q_depth_max and both
size fields to 0 on every establish, so only the second report matters
here.

Suppose the first report was complete, so the rebuild was attempted.
The rebuild then fails, and the second depth-one report leaves out one
of these values. The error propagates:

mana_hwc_create_channel()
  mana_hwc_prepare_channel()
    mana_hwc_rebuild_channel()
      mana_hwc_restore_bootstrap()
        mana_hwc_validate_report() -> -EPROTO

HWC creation then fails. Under the first-bootstrap rule, the driver
would have kept a working depth-one channel.

Is the stricter check here intentional? If so, could a comment or the
commit message say why? The commit message describes the default-size
rule only for "the initial report".

>  
> -	return err;
> +	return mana_hwc_finish_channel(hwc, report);
> +}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/hwc-v14.a50d19af5d5945c699eae0cbc4b94128.0%40linux.microsoft.com
