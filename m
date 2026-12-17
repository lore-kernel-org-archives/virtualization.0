Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797524977;
	b=JpbzRkwnsGphkaKGATLag2Fl5/3X3sh8YukSm4sdI5A7P8dDBAg/4ow7TY4z8Uf0u7h5
	 Q0Eq3Q8AbtylFTw8jKPpUfYpIYNl4RA87GK4SLhE1KGVccA4cecJXRAbia9N4hYDteSZO
	 fMTXTTunerAih4TBhDwFkh3mnOXbBNJaFl0h6xhzR1eK5w/QNjO1rZ9EcZ3HAI/OvxKMs
	 JK8dDo4bL1oi10cV8aUK8bu4r3pEl/m/+HpCrXYftCVVgKwbyAaB7Ro6jaXJFOboFMOck
	 GZg6CF1q6XWonwYAGqhXqCtjBdZBWT6rFZo0aByFaPeSli8t4V27LTXdjp3BNhw3sOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YdXtIWUzvWdSpPIPg/PlGm0g6dlUV1Q6A9iYdHlmA94=;
	b=FiB9ml0mJKf24dwkQieCRN5xmi7w4TMJQzStT+6LePd2HTUIaDU6PYwinBjhQXyHDWEp
	 eTACBjcSEAw3TYCc/9Tgl/P8hwELMqCR3jlb41NftOReL3uBrsqgsgCwuDj50ezThQ2X0
	 CfxsBigKYx+20O+BygYsKE6ksWEnhq4Q9Vok/OXPdmUDOBMZkQR8wCNKuiA+vwE6ny7y+
	 g2R0ZHbsH+Q+VHg+aVm86uU2/i9vwpSOA93oCPmx9nv8QkehQ9IDaUiYbDSOd0iOxWoP6
	 ot57ia++W+lvHKOIEoobIgTPP/5yZSHP07DNHim81RpL63Im5QvXca40YVoB8GbFu/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjEY0Sco;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08BC9606A31D
	for <virtualization@lists.linux.dev>; Thu, 17 Dec 2026 16:29:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WjEY0Sco
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD551F000D9;
	Thu, 17 Dec 2026 16:29:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797524976;
	bh=YdXtIWUzvWdSpPIPg/PlGm0g6dlUV1Q6A9iYdHlmA94=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WjEY0ScoQsPuRAMsFyG4HJocUEvLbUwOnXuXlaoaceyHdrWlpK14YWnBl5eT9eMmx
	 JPvgN0h47ORCvkAA63EVm3A9lF7nnIAGsEDl5P8SMG0qzaoporTDbcEOFl3rBHFHlw
	 ct5eDNNqyuzA+p6Rnlb6PrBU2qnyMwoc+zLILxi7Pj0r3M20TvfJsSgoQ4WYjtYbLw
	 nv1sTmb4s8OpoPYV3r7DBLdEGmKgnaGBg1OHRlcgYfp8anHisM5Q4994u+YLQrvuOT
	 enNf6pYxTfnaWCEOOhJGZzSFBRkg480NSYZDFQV8zourEtqsE6VfyEFGmDzTsAI6C4
	 w4rnWFnZbsiiQ==
Message-ID: <sashiko-outbox-275653@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] tools/virtio: test device removal with a held link
 announcement
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RXVnZW5pbyBQw6lyZXo=?= <eperezma@redhat.com>
Cc: virtualization@lists.linux.dev, "Michael S. Tsirkin" <mst@redhat.com>
In-Reply-To: <20261217162201.2446502-4-eperezma@redhat.com>
References: <20261217162201.2446502-1-eperezma@redhat.com>
 <20261217162201.2446502-4-eperezma@redhat.com>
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
Date: Thu, 17 Dec 2026 16:29:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tools/virtio: stale announce_pending causes detach() 5s stall
  after reset
--

commit ef5ae7188d1f15fb33fa568135b0a06fbad24fa0
Author: Eugenio P=C3=A9rez <eperezma@redhat.com>

tools/virtio: test device removal with a held link announcement

This commit adds two test cases to vduse_net_test to verify that removing t=
he
device with VDPA_CMD_DEV_DEL or unbinding it from virtio-net completes while
the device holds a link announcement acknowledgment.

> diff --git a/tools/virtio/vduse_net_test.c b/tools/virtio/vduse_net_test.c
> index 0e55fa35a3f44..d7615db772bb0 100644
> --- a/tools/virtio/vduse_net_test.c
> +++ b/tools/virtio/vduse_net_test.c

[ ... ]

> @@ -744,6 +769,10 @@ int main(void)
>  	test_allowlist();
>  	test_announce();
>  	test_held_op("link down with a held link announcement", link_down);
> +	test_held_op("device removal with a held link announcement",
> +		     vdpa_dev_del);
> +	test_held_op("driver unbind with a held link announcement",
> +		     virtio_unbind);

[Severity: Low]
Does detach() stall for 5 seconds on every passing run of these two new tes=
ts?

When vdpa_dev_del() or virtio_unbind() succeeds while an announcement is he=
ld,
virtnet_remove() resets the device and delivers VDUSE_SET_STATUS with statu=
s 0
before returning.  In handle_request(), the !req.s.status reset path clears
vqs[i].ready for all queues without clearing announce_pending.

test_held_op() then calls detach(), which sees announce_pending still set a=
nd
blocks in wait_for(&announce_acks, acks + 1) until the 5-second timeout
expires, because process_cvq() returns early while !vq->ready and
announce_acks never increments.

Clearing announce_pending in the VDUSE_SET_STATUS reset branch of
handle_request() would avoid this 10-second stall per passing run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217162201.2446=
502-1-eperezma@redhat.com?part=3D3
