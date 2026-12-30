Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612150;
	b=xV7U+Q08z8fUuZUHmricBN9U59u2H0tqn0Y+g3UiAitGoFxsBlE0p0E8l4MEhcdYIGrw
	 FXoCmvaULTY97wxxta+vagtvK9c+RXYGF34IFqMDxkPRtIX38yZZYKUuJSrRmMNXygyn4
	 ZSim1SPl3lvZARrZ7Olr/Kw5MxrW2f0m5fWtKJWUVaoCEy2ZJciai1RL4kUSww/BqqbJL
	 zAvp61wXrsyv/4gLCZuo3TqhLPMJm6ZRRJLkJZw6CcGUQgFnZMDow+dnWlAEASNPuEq2e
	 umAgEPEvK8I3ctl0zqzYf0dNEaBXgaeBeDsXaZ0deC1YYTPjS5aZv4tLVizvZCS0vGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612150;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=w8ydLGivZNV9Kgfa7rS2QMtyt/a125ZuUSFHPKMHgOk=;
	b=ZtFq2H6eggvjiOu5y+40V7CtmAt5VpoWsM6N09Ei90dudVWH1xDdkVqMBYTmiV2mKQsT
	 a2ugFa3L2nNThs78YiAELsA8C9kG7U0rXdlHUQrrL4ICHYJH0g7uTU7mvy46nUWK7+ekY
	 2CyWnLYWrnoJL+Wfwuy4DPSnOXccmC9Yv4k+KWejUM+HoTHQAf3VL2+k6ZRw7Y5/eU1Ag
	 eTwgn9xsXFAm6XDUO8+LNJivUVkNvH/ynXM7vcWaqcYwOXw9GgOLyDSC6e5BQ29gVzg/f
	 9hYh8itoWPGktwwdsgwFfWCvXv6gKqRY3tw5GGJf1mEKYn4BdLbqdOHppb5bPZWYxRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="oWy/Nbdf";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DAEB606A31F;
	Wed, 30 Dec 2026 06:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWy/Nbdf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AACF1F000D9;
	Wed, 30 Dec 2026 06:29:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798612150;
	bh=w8ydLGivZNV9Kgfa7rS2QMtyt/a125ZuUSFHPKMHgOk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oWy/NbdfJjYMWrh4W8xVODtUyloM5u341QdbKW7YKym38qhc8qwP8r0Qq+sBxUCAl
	 1hxGpw3gGqx6wNilpTzvk87OMTyXNg/hAaTbVJF6p5uzk8KrRuqzv6/aiBd/EbiNNl
	 ugW6vYRQNN+Lp6EZ8a8bIYrBC+3zh+GHkP85uNUus+SDObSXytWsLNGT5ktKzjMOaj
	 qMraGvDq14xIJCmcZPQdXhNy/7vRvriMrHR9Boof+t7aGkJhsLfInw65Mrr3Tlj53Q
	 1dHYRHFlQ5MGmO3Aexrgr2HlHOmAd1IWhZCDrUzAwOQNN6I1M6naa3C6ko/3cgTncn
	 l8jnucAHXKgUw==
Message-ID: <sashiko-outbox-292352@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 09/25] drm/msm/dcp: Handle asynchronous HFI responses
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jayant Shekhar" <jayant.shekhar@oss.qualcomm.com>
Cc: virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-9-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
 <20261230-jshekhar-dcp-v4-v5-9-a036104d5bbf@oss.qualcomm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:29:08 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/msm/dcp: single-slot resource_vote_buf overwrites
  unconsumed votes
- [Medium] drm/msm/dcp: unhandled async HFI events fall through to sync
  completion
--

commit 8c4ce45e05433ff571a8949c6a2e03be7df45664
Author: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>

drm/msm/dcp: Handle asynchronous HFI responses

This commit adds asynchronous event dispatch, capability payload caching,
and deferred resource-vote handling to the DCP HFI response path.

> diff --git a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c b/drivers/gpu/drm/msm=
/dcp/dcp_hfi_core.c
> index 5f5e7ef4ece36..c33cb1e708286 100644
> --- a/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c
> +++ b/drivers/gpu/drm/msm/dcp/dcp_hfi_core.c

[ ... ]

> +	case HFI_COMMAND_DEVICE_CALLBACK_RESOURCE_VOTE: {
> +		unsigned long vote_flags;
> +		u32 payload_size =3D pkt_info->payload_size;
> +		bool valid =3D pkt_info->payload_ptr && payload_size &&
> +			payload_size <=3D DCP_HFI_RESOURCE_VOTE_BUF_SIZE &&
> +			payload_size % sizeof(struct dcp_resource_vote_wire) =3D=3D 0;
> +
> +		if (!valid) {
> +			dev_warn_ratelimited(hfi->dev,
> +					     "dropping malformed RESOURCE_VOTE payload size=3D%u max=3D%u\n=
",
> +					     payload_size, DCP_HFI_RESOURCE_VOTE_BUF_SIZE);
> +			return true;
> +		}
> +
> +		spin_lock_irqsave(&hfi->resource_vote_lock, vote_flags);
> +		if (payload_size)
> +			memcpy(hfi->resource_vote_buf, pkt_info->payload_ptr,
> +			       payload_size);
> +		hfi->resource_vote_len =3D payload_size;
> +		spin_unlock_irqrestore(&hfi->resource_vote_lock, vote_flags);
> +
> +		if (payload_size && !atomic_read(&hfi->shutdown_in_progress))
> +			schedule_work(&hfi->resource_vote_work);
> +		return true;
> +	}

[Severity: Medium]
Can overwriting hfi->resource_vote_buf silently drop earlier resource
votes?

dcp_hfi_resp_work() drains all packets in a response buffer and all
available RX buffers synchronously, while dcp_hfi_resource_vote_work()
consumes only the single latest snapshot asynchronously and leaves
hfi->resource_vote_len set while hfi->resource_vote_cb is NULL.

Resource-vote payloads carry variable-length (key, value) arrays across
distinct power-rail and interconnect bandwidth keys
(HFI_PROPERTY_DEVICE_CORE_*, LLCC_*, DRAM_*), so a second packet arriving
before the worker runs discards keys present only in the earlier packet.

Unless firmware guarantees every packet is a full snapshot of all keys,
queueing packets or merging entries by key would avoid leaving votes
stale or under-provisioned.

[ ... ]

> @@ -308,6 +539,8 @@ static void dcp_hfi_resp_work(struct work_struct *wor=
k)
>  						"HFI error: cmd=3D0x%x pkt_id=3D%u\n",
>  						pkt_info.cmd, pkt_info.packet_id);
>  					dcp_hfi_complete_pending(hfi, &pkt_info, -EIO);
> +				} else if (dcp_hfi_dispatch_event(hfi, &pkt_info)) {
> +					/* Event dispatch runs before flag handling. */
>  				} else if (pkt_info.flags & HFI_RX_FLAGS_SUCCESS) {
>  					if (pkt_info.flags & HFI_RX_FLAGS_INFORMATION)
>  						dev_dbg(hfi->dev,

[Severity: Medium]
What happens if an unhandled display event or LSR capability packet
arrives with HFI_RX_FLAGS_SUCCESS or HFI_RX_FLAGS_INFORMATION set?

dcp_hfi_dispatch_event() only handles 6 of the 25 display event commands
in HFI_COMMAND_DISPLAY_EVENT_BEGIN..END and omits the 4 LSR capability
responses (HFI_COMMAND_DEVICE_INIT_*LSR_WB_*), so any of those return
false and fall through to dcp_hfi_complete_pending().

Because dcp_hfi_complete_pending() looks up hfi->pending_xa solely by
pkt_info->packet_id without checking pkt_info->cmd, an unhandled async
packet echoing an active packet_id will prematurely complete the wrong
synchronous command with the wrong payload.

Handling the full display event range and LSR capability commands in
dcp_hfi_dispatch_event(), or validating pkt_info->cmd in
dcp_hfi_complete_pending(), would prevent misrouting these packets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-jshekhar-d=
cp-v4-v5-0-a036104d5bbf@oss.qualcomm.com?part=3D9
