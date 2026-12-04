Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426173;
	b=oM4sZ1kMs6fa1GTFLDXG0Uu4NJZHP2K80rGJtFTaRgwR5lfGJamDQKWcNtYU4+T5G0Ng
	 m32BFRDei9TsxE2RfinNm8v+0kQM/XtG4WrphSPdzl65T2DU82XZd3qQJRA/AM0oSaOP+
	 TFq+TO5nQWSTCOkS1obta6tAf0JBCv+8M6wiB2KjUCXUnHwbybNZk75w2AKsvXtioXKCJ
	 zLfaZ+rvqJ79I+V7I6GdsT+P/Vvqev53CpLCEdzIY/3oCbsDbRD+xIckpcV1dvw1Ps/4S
	 7o49qr/fWLJd2W0QwyhIGDeu4GjIfcTTztJcp3tMO4E6sb6r3SaN5etNs6fh7o6FboA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426173;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=uA5NmM+vzKMPhOn+jSeeidOvVvl5Zo/UkVJz+x8U/AM=;
	b=k1WeNNW2RC9tRt7QxvTowrLzEBX1zd4jjqco0oNysIlu3CFw8B8ba/3Ahq9YMKbZHgyw
	 cVgJEWZ23wd+EqctvEyIcrJkKUmdf8vQzs2WT3HGeJ9m3do+pFxz4eHZfxdCDIuEjn6QW
	 fp98eog1OaquIW7Oe+nhNacvDYPLjItNYS+5CROTM0D+vP23qiQaDNKqHGJggK8Wwfq2A
	 ZiNRvY/XCxwQ5EyE+bzo4XpwAzrf6gesH1GxrqFoAUWEnh4WsUp0++o90uTVzrmJA36w1
	 CjprtGou4T+/axbiNRn3VZF5V7qbytbI9m38puMfLoMvG8HuusMoaxEKCDc5tR5mrWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=C0aEPt8F;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Vg3vUqM5;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77D55606A322
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 23:16:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77D55606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=C0aEPt8F;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Vg3vUqM5
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id D745F1D000FA
	for <virtualization@lists.linux.dev>; Fri,  4 Dec 2026 18:16:12 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-11.internal (MEProxy); Fri, 04 Dec 2026 18:16:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796426171;
	 x=1796512571; bh=uA5NmM+vzKMPhOn+jSeeidOvVvl5Zo/UkVJz+x8U/AM=; b=
	C0aEPt8FdaY1U5RZdTI9uFbJvelH1k7EnuG1D2oDvOYBFVP7m9/FvQDqTV7P9Ugc
	VMI8zZb9aLKpnhgbLaW5c8J02YXj7vt9YxjbKeZCOIAAiScOA2lGI5mMbfPkZqVQ
	LvLB4gMI28fvgnvLhe11gmIqUEABEDtoZFcPss1at/6p1TeRpJQiIKxzx6cl/vdI
	2+bJEs1pZGnTAxl/6dc1TZuMYoskReqcNZleRi/QIyhpPqI8bNaaBJlPpYKAbVGR
	h8qO6yzq9Wu/vG28/mQ4het7AmgifdpPfMKVpuGoYr/NRzp/dabC0TTdKCs7iX24
	wr01iBt6F8g+HwUpunYybA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796426171; x=
	1796512571; bh=uA5NmM+vzKMPhOn+jSeeidOvVvl5Zo/UkVJz+x8U/AM=; b=V
	g3vUqM5hiELfs8jL13NNHDZONhjEdnJa4bd01YVRSVyIiCLwFu3980Yty7S4CV64
	6TxtswwojX8Tj67SYI5zHXPxBPdfNV8xbCz3Icy4D+xahUycDHvSLZ97Jyjf1H+O
	QZpl2Xpv/pLl/kjyxMOkI5nGf52jlXu6ZzC4N4+T3c77NRCr+jkSoSt+dB5bgy1/
	do+tpV2zJzsqNae2a94OeV1k/XOigE1pGD2QAI6aWvLYCGnlD968THfUcJ18cmRG
	BYUL8WkcCgvapdq0Grv9NKJYqLMljoIXfWU96R1DFNFQUGKP5TqX2nJ2ZTKZw/p6
	HxDWos1qEaMLvyW+SeYCQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796426171; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PHZpcnR1YWxpemF0aW9uQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:HHMKZ2dPw0wAo4rav5NE5qDwO5sXGRVmmOptciPiefBmExT
	p1WLrf1jdRakaFl8Wm5aoh2CRrcvtFxTLh9RnoooVvKpMJcRiUEFO9yRWKxIWGqI
	S0fLouZvicevZDAHGK3u1dKVuGNr18H2seu61kbf6Q/3gWOszzQB6H/PQWHC6ukr
	jzpD4cnFhXIltGpRIJrEMmFMpLJyhtRWn2vlxNb0QXKWb8SVuvsckN9InqnkxuP2
	/YAqru6QUsj89CtGfg3yo+IX1e9zjRcY2B2QCZm/brdznP/+EYiqQI9curTO6o10
	zSUQeJUSvN5kRJzNPr3/gpY99cmOTrDsFzpNIww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:I4LFFp94kEHtD0fz2V243qdeAtCskYZaoWr7xh1xSa8=:igQj4USZ4sIJtGH2gU3zyI5ErNTcmSAEvc6uSJw0kt8=;
X-ME-Sender: <xms:u0kTa4hZeS4IMIiOYnc8OilsHtwAEbE-hULQ3CWWUEB5KirOQ8PEIQ>
    <xme:u0kTa7BsZL42P2DMek0wJCM4occriUhswhJ5cUfsUifLBaklP0zMjBMlIQ5F2ggyO
    PoeShWnIB2J-jBEBROq4murqtZjlXNhwQgqZixx4v4vo81DWlO3vQ8>
X-ME-Received: <xmr:u0kTa2v15kTpnBfkk15V23iDDiAG0mjezMZZ-ANDgfRFR3Z0XG_sk46skIvIrg>
X-ME-Proxy-Cause: dmFkZTFTvEzo3MlaiMrDb+d5fRuylaiuZAWHE68zyXCxSNntPY1Mt6g99DBvdlXdJxFoiX
    I3qocK1osTA7QVNwBe2e5/D1RfqAfHYxQxwg0QC95PDPy9OGcCCQt2O8/+/6fFyjUQKE8U
    Rcoy50PvVSPV3spsP16U9AfEV3g12X14OjMG7HrVAShCfGQXpaBBM9Hu/LXEo85QQsT1SV
    lujb/RVBOZNyv6gBKsVZSFZkmVTgxyJ6m7Avriuv2qpE+VJFDDm0BZl19NhqXU3AmfcP1P
    88MWt6ekw8G8T5soLgkCtzyk+r3pdVgRMlCcFwxFmHHAIrvyxVbnfO3pK6blwLOQH5AQQQ
    bhvlLJfKeNtXTyM+rSwtRf4AamjQorOJ5+DSKRM7xC5OoDw7J+EvtrAhPnRs9jNfSc2O2U
    q4UofGb8uuiH5+GsAz59TG0TMK3fLOP6xqrX5UdvWC0Ry663gCdcXnNb4yRVejN4xM/qHj
    MwTbSBBQ6bzsQ5GyPeiwrmmp7KOyrJSWr59d96GIPy+v6nhGFDzATEfQkb3geXvHPWldDD
    b8pL/+ZnCVDGlvwu3DemYq0Xi7QE+dhn1UqDnUTCRg2fum1bswCSFepzwFytqi+Ly5RpwE
    hM76Sfs/8q/ROB14Ljth7A36LS7OD9d3zFemidx+dum5meEdBG6Eq79z9NdQ
X-ME-Proxy: <xmx:u0kTa3eeMMBuAWEjXpvsrukgXMY3pO94T1Z_o-b5W67yNMYU7JUWDA>
    <xmx:u0kTaz-ziU0dVSU973ZKbnY17S2Sq5efiIlm3x2aaOhij1FzZNESUw>
    <xmx:u0kTayTMc83Zm8zhHhWZyc4ACzwblZz5Xck219k3onQ9T9aMahmSuQ>
    <xmx:u0kTa0oYBHTiylStvS3THZz1PmzKav4SdV_0B3jGLd3L3l2ZkDWgew>
    <xmx:u0kTaxgSOFCi9WMrzr6f62bs_nrFhixf9_Vrik1L8MiOPkHR1s5JYMSr>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:16:10 -0500 (EST)
Date: Fri, 4 Dec 2026 16:16:08 -0700
From: Alex Williamson <alex@shazbot.org>
To: Qican Ma <goonsomeway@gmail.com>
Cc: yishaih@nvidia.com, jgg@ziepe.ca, skolothumtho@nvidia.com,
 kevin.tian@intel.com, kvm@vger.kernel.org, virtualization@lists.linux.dev,
 alex@shazbot.org
Subject: Re: [PATCH v2] vfio/virtio: read migration buffers and f_pos under
 migf->lock
Message-ID: <20261204161608.3c07f7c0@shazbot.org>
In-Reply-To: <179550684893.38679.618538654837589800@gmail.com>
References: <179550684893.38679.618538654837589800@gmail.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 24 Nov 2026 15:54:08 +0800
Qican Ma <goonsomeway@gmail.com> wrote:

> virtiovf_resume_write() reads migf->buf and migf->buf_header and checks
> filp->f_pos against vhca_buf->start_pos before taking state_mutex and
> migf->lock. Because virtiovf_pci_resume_device_data() opens the file via
> stream_open(), FMODE_ATOMIC_POS is cleared and concurrent writes through
> duplicated file descriptors are not serialized by f_pos_lock. A racing
> writer in VIRTIOVF_LOAD_STATE_PREP_HEADER_DATA can free and reallocate
> migf->buf_header under migf->lock while another writer still holds the
> stale pointer captured before the lock.
> 
> Move the buffer pointer reads and start_pos check under migf->lock after
> checking VIRTIOVF_MIGF_STATE_ERROR.
> 
> Found with an LLM-assisted code review tool and verified by inspection on
> v7.4-rc4 (b6a9fa34ce4). Build-tested only due to lack of virtio VF
> live-migration hardware.
> 
> Fixes: 0bbc82e4ec79 ("vfio/virtio: Add support for the basic live migration functionality")
> Cc: stable@vger.kernel.org
> Signed-off-by: Qican Ma <goonsomeway@gmail.com>
> ---
> v2: resend via direct SMTP without line-wrapping corruption in the diff.
> 
>  drivers/vfio/pci/virtio/migrate.c | 13 +++++++++----
>  1 file changed, 9 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/vfio/pci/virtio/migrate.c b/drivers/vfio/pci/virtio/migrate.c
> index 4b1e5502f0a..5e47f349511 100644
> --- a/drivers/vfio/pci/virtio/migrate.c
> +++ b/drivers/vfio/pci/virtio/migrate.c
> @@ -918,8 +918,8 @@ static ssize_t virtiovf_resume_write(struct file *filp, const char __user *buf,
>  				     size_t len, loff_t *pos)
>  {
>  	struct virtiovf_migration_file *migf = filp->private_data;
> -	struct virtiovf_data_buffer *vhca_buf = migf->buf;
> -	struct virtiovf_data_buffer *vhca_buf_header = migf->buf_header;
> +	struct virtiovf_data_buffer *vhca_buf;
> +	struct virtiovf_data_buffer *vhca_buf_header;
>  	unsigned int orig_length;
>  	bool has_work = false;
>  	ssize_t done = 0;
> @@ -929,8 +929,6 @@ static ssize_t virtiovf_resume_write(struct file *filp, const char __user *buf,
>  		return -ESPIPE;
>  
>  	pos = &filp->f_pos;
> -	if (*pos < vhca_buf->start_pos)
> -		return -EINVAL;
>  
>  	mutex_lock(&migf->virtvdev->state_mutex);
>  	mutex_lock(&migf->lock);
> @@ -939,6 +937,13 @@ static ssize_t virtiovf_resume_write(struct file *filp, const char __user *buf,
>  		goto out_unlock;
>  	}
>  
> +	vhca_buf = migf->buf;
> +	vhca_buf_header = migf->buf_header;
> +	if (*pos < vhca_buf->start_pos) {
> +		done = -EINVAL;
> +		goto out_unlock;
> +	}
> +
>  	while (len || has_work) {
>  		has_work = false;
>  		switch (migf->load_state) {

Applied to vfio next branch for v7.5.  Thanks,

Alex
