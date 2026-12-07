Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796671442;
	b=YNpeEVuKPEyRCzYoI1ADaZ3l82inYK2hH7QdxFwoJz+bvjh3iTb4iUEkLpgKQIdJ1S8K
	 vawmlVvpocjrEMk9K2ksJ3OaGuBHs9os0xf7abrVwYEmqZTeKxPYAuhD7lYfP2fdGU/Tb
	 8+naIkVmxaalWRjrnyb38n5FLOFqj3LK51gCEIjdrkcDqkcyOEBD2Q/3/kRBXXGLEuxcA
	 eElDiv19INXV37LpsCjI/ZL3p6JwIfD7cpd72VTBjUlp00EUrVstqLfvx65eleDJQiGMz
	 HGZ0bPVRpa3ETA4NNMiJ+ymSNnOtUEtLuk7xn1WcuFpfAYaX+af+CMGetz2UwflEmbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671442;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4vaLRE9AjOUqhooVLJPYeXCJHGkDyPO7xLMkAUoygGw=;
	b=qNLL/2e+i5B9nCNyoKTyORrLEKTKH6EftSsNKxmcs2YyvxqVKl83f/4uGStfyVdhp30e
	 ReMRkex+t76fyw7RfFZUJc8ULLKjfXfAwECbKOkzBiFJh3FrWLlyN0TxVziuleIkU81NM
	 2RVi7T3fu+ms0ESchgC7AEPq6qnzYcoXiUEc8bBlaDvoS7TJR8lKqGd48wZgwLZ+vB98Y
	 hLfvb7plYZFHk75tLj7923T3n5AuD4cEG2GqnU3iWmljM5gnM4xhPmEII97Z9t7saY3lW
	 7avJP2Qx1JEb1K1w8B9cBsMoUdeFJQYwXQzl+jEEwLLJJgKU+r9OwkHB2xXP+bwidzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=shazbot.org;
	spf=pass smtp.mailfrom=shazbot.org;
	dkim=pass header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=hn+KcTSS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1m80Ayl6;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB63606A31D
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 19:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB63606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=shazbot.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shazbot.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=shazbot.org header.i=@shazbot.org header.a=rsa-sha256 header.s=fm3 header.b=hn+KcTSS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1m80Ayl6
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B58527A027F
	for <virtualization@lists.linux.dev>; Mon,  7 Dec 2026 14:24:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 14:24:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=shazbot.org; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796671439;
	 x=1796757839; bh=4vaLRE9AjOUqhooVLJPYeXCJHGkDyPO7xLMkAUoygGw=; b=
	hn+KcTSSSbnaCjAwzQ8qY3DMm9ZXFBuEnyM/jSK4/bdCCpCxvc1nggrqCHeC0YMU
	djgQAY7Jo//sC/rrYPH6HY/bNnVfJcvk/S1BZ4HPT+dnFE+FM+gEsq1DTc3pYVBJ
	CuzHINuJFBLNeFa+RpNtL1KVQxJU94XGx3sDwElkGeBrZIf/jrv5C6bZkvb9BKAR
	WehOd36s00PYfL+JQtmVxbtpzQx0kArsxw0++g6bY8KTEAG6txd4ZDsObjMuXP//
	Y0pdIkHKdCo+PbmHgpDPCb+4s/7dDCVvxsQloGMB8Pt2s6dWgpkoJ/EpBPuzsxNs
	gO0qE4NLfo4ywf3I8Z09BA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796671439; x=
	1796757839; bh=4vaLRE9AjOUqhooVLJPYeXCJHGkDyPO7xLMkAUoygGw=; b=1
	m80Ayl6QCKusA+WpZPpL3/84YlnwjE5KO9fJ6HnDxETVPwwbxbCmMgNX5ltHmE8a
	j3OPRBRYu1FXoKFZuRz1acwNaGGsGNaaPGYzvrkQkRlxpo4LMU3IXTshungrxbW4
	/qztXsaaVnO7yXvzJo8aZ+iqv96iR34PtHUsbjq6lxa27vqZfuJb+WMgX0aEv+Vq
	8Nd/osBJ2h07QQtXYf0dr2mIwM7eLiBRlwBlhSq3J8H3iNILn07Dr2w2FZoLNOiF
	nVel4KuMcNZF7XURgvLllGlRj4g1mZbDWlRL0mJzv8yB8rgBqETn0YfLNRNAUVAK
	itYQXv9SOaLP3KKjX0+qw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=shazbot.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796671439; d=shazbot.org;
	mf=PGFsZXhAc2hhemJvdC5vcmc+;
	rt=PHZpcnR1YWxpemF0aW9uQGxpc3RzLmxpbnV4LmRldj4=;
	s=fm3:rsa-sha256:YWcXlyx3CMIouahFTGA0jpPdvt69N+ck5A2ZmWpyad0Tn9B
	lY2vMpMrBEqRy5PDQQohSMgEjBguQkpYM4SRKo3c70PN6zprfDTbVoso3p83gFwS
	ip0CO8TGbJdy64qr7h3fHiDc0j8cuq+kPBBMI0boCAlzipNNS3pho6zXpPL6rLfy
	WuiPsNo+KkMF6lccijRpxIO15TiSGYRu77+UKHbmjtJrxd3MQDL17MygszKE8EmP
	pyUnE1AxSs6Jx1sfxr9PdDy/eex9Ep2IK8XIg9tIxBTJpitV62HrC26UTJvTU7Tk
	SLNre4Fi2HY98tTAg/30ayNa93+gCkntUlG5CNw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:UgpkOGo5+qKNPrGxMG00j6XDJ3kIxGtvlXxq9IFuC5A=:B29TE8EUGaXJieq56hiDm+Nb3h6jD3A7uK5LOZDOQH8=;
X-ME-Sender: <xms:zwcXazMFH43SHkr6HPXeq6OoCRFSdlkAXEacI4XP_WwBDf-8U1qrEg>
    <xme:zwcXa2Ha4yTutJ4Dvw4h6YKz8I3sDmRpTxs-gP3fHEU1vks4fcTPpa9oV-s73sQEp
    2eMuCAvAZaMBwEPiEgjJPOiPo7T3NRjQQbNShcVzIX7L75h8UV0F8Y>
X-ME-Received: <xmr:zwcXaxwvPKQ6dhyFWsmgVsjND3AOfBxqgcaqGfDnusbUxB7GpOmpOTwyvjdyKA>
X-ME-Proxy-Cause: dmFkZTFnHh8MGcTh2g2m2Syae7XqjCJzA3zKOLfoUBgKJcQpayYyy8uIoyOzhmk15yS/zQ
    aMGXGxrZoXwlbuh+YJli79p2jl3n22jEKTP8pVWt+ZeVKgyAJx6CloSvoxZndsWBUP87ba
    ua9ynj+0wx1QKOUMo795B5GmrN4IvPJJC/+Co2hySBnyCZzCPOmxHElflGYvZcQPK+se8F
    wIChTLkgkUzTGiNowbSMQVyShVpVdS1pPnhzT0ckkSiqzygx6xdrfecOpAFJJ9RRGgZPhI
    Z8IoDqSRvGAgUKlPgHiRBFSbSUpu47TNmCDMHPv6qVkqNbMGBrjCfCKi/s+p/WbEmoP5Oj
    +9b7QjTyVtPiBWC3rcw8Cue2i6pIXpvBfCLznPe7S/LW0/Uuwn6iGYNYd0THyBMoBqYmhb
    pkhMXAsriPZS9hKmFg3BlrCP3yGdhxEaKLqht2gMeE/o2AOEfYSWtjau6cuLoxwJxfmRLo
    0Qb6lDYNKHr2u59soY7zU/kYOz4rJOuC4CHrKs95+4YB6pr6OcYgjE1ogKec5KMzC2qY9I
    SXpXqEhN+wltvBz+XvSQz+HlcCyjHQjDBD6FI1FuOOMOdfXctOGJtI4DdRWH5FGtbz7LfB
    jcpLYNmIXl/qXH6lftPVKg2J8+w+uGQ3Jd+DRf6mfMdHljmF/21Ys+ywCydA
X-ME-Proxy: <xmx:zwcXa3q1LQiiT-83w46PAcAR_RMifRKgdBQ6lA-3RqSWRMjgvWcnlQ>
    <xmx:zwcXa3kC6iEZEcI_QMm8pqFEJ4z3NpOxUZUn8bFSiAWZ34dirvu5Jg>
    <xmx:zwcXaxVj1Uln6X8weHpfq9NBjpEv1fySI_xfK8LXsWuzBDSCPj73Mg>
    <xmx:zwcXa7oYJk3dLlEJ2k9r3Wn6UCdZ8R7fM8t3NpRionFDoBbrpt_YIw>
    <xmx:zwcXa_6A7KvA2g9YmGPw-0Y8yOmSR5qM9pE6tV8Hi4L3JadT5YDVsSOY>
Feedback-ID: i03f14258:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 14:23:58 -0500 (EST)
Date: Mon, 7 Dec 2026 12:23:57 -0700
From: Alex Williamson <alex@shazbot.org>
To: <mhonap@nvidia.com>
Cc: <jgg@ziepe.ca>, <yishaih@nvidia.com>, <sumit.semwal@linaro.org>,
 <kvm@vger.kernel.org>, <virtualization@lists.linux.dev>,
 <linux-media@vger.kernel.org>, <dri-devel@lists.freedesktop.org>,
 <linaro-mm-sig@lists.linaro.org>, <linux-cxl@vger.kernel.org>,
 alex@shazbot.org
Subject: Re: [PATCH v2 3/9] vfio/nvgrace-gpu: Return 0 for a successful
 resmem access
Message-ID: <20261207122357.10fa96d8@shazbot.org>
In-Reply-To: <20261206123843.1727988-4-mhonap@nvidia.com>
References: <20261206123843.1727988-1-mhonap@nvidia.com>
	<20261206123843.1727988-4-mhonap@nvidia.com>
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

On Sun, 6 Dec 2026 18:08:37 +0530
<mhonap@nvidia.com> wrote:

> From: Manish Honap <mhonap@nvidia.com>
> 
> For resmem, nvgrace_gpu_map_and_read() and nvgrace_gpu_map_and_write()
> return the byte count from vfio_pci_core_do_io_rw(). Their callers
> treat any nonzero value as an error, so a resmem access returns early,
> without advancing *ppos and without the 0xff fill of a read past the
> end of device memory.
> 
> Return 0 on success, as the usemem path does.

The scope of the issue isn't well positioned here, we can return short
reads and writes and (depending on the caller) will continue at the
next offset.  We're typically using QEMU, which exclusively uses
pread() and pwrite(), where the positional update isn't used.  This fix
is therefore limited to streaming use cases, ie. read() and write().
 
> Fixes: 701ab935859f ("vfio/nvgrace-gpu: Add vfio pci variant module for grace hopper")
> Signed-off-by: Manish Honap <mhonap@nvidia.com>
> ---
>  drivers/vfio/pci/nvgrace-gpu/main.c | 22 ++++++++++++++--------
>  1 file changed, 14 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/vfio/pci/nvgrace-gpu/main.c b/drivers/vfio/pci/nvgrace-gpu/main.c
> index 5ddec340b73b..40bdb83cd8e4 100644
> --- a/drivers/vfio/pci/nvgrace-gpu/main.c
> +++ b/drivers/vfio/pci/nvgrace-gpu/main.c
> @@ -757,6 +757,7 @@ nvgrace_gpu_map_and_read(struct nvgrace_gpu_pci_core_device *nvdev,
>  {
>  	unsigned int index = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
>  	u64 offset = *ppos & VFIO_PCI_OFFSET_MASK;
> +	ssize_t done;
>  	int ret;
>  
>  	if (!mem_count)
> @@ -784,10 +785,12 @@ nvgrace_gpu_map_and_read(struct nvgrace_gpu_pci_core_device *nvdev,
>  		 * BAR through PCI_COMMAND config space register. Pass
>  		 * test_mem flag as false.
>  		 */
> -		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
> -					     nvdev->resmem.ioaddr,
> -					     buf, offset, mem_count,
> -					     0, 0, false, VFIO_PCI_IO_WIDTH_8);
> +		done = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
> +					      nvdev->resmem.ioaddr,
> +					      buf, offset, mem_count,
> +					      0, 0, false, VFIO_PCI_IO_WIDTH_8);
> +		if (done < 0)
> +			ret = done;
>  	}
>  
>  	return ret;

There's a simpler fix for both:

	return ret < 0 ? ret : 0;

Thanks,
Alex

> @@ -900,6 +903,7 @@ nvgrace_gpu_map_and_write(struct nvgrace_gpu_pci_core_device *nvdev,
>  {
>  	unsigned int index = VFIO_PCI_OFFSET_TO_INDEX(*ppos);
>  	loff_t pos = *ppos & VFIO_PCI_OFFSET_MASK;
> +	ssize_t done;
>  	int ret;
>  
>  	if (!mem_count)
> @@ -922,10 +926,12 @@ nvgrace_gpu_map_and_write(struct nvgrace_gpu_pci_core_device *nvdev,
>  		 * through PCI_COMMAND config space register. Pass test_mem
>  		 * flag as false.
>  		 */
> -		ret = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
> -					     nvdev->resmem.ioaddr,
> -					     (char __user *)buf, pos, mem_count,
> -					     0, 0, true, VFIO_PCI_IO_WIDTH_8);
> +		done = vfio_pci_core_do_io_rw(&nvdev->core_device, false,
> +					      nvdev->resmem.ioaddr,
> +					      (char __user *)buf, pos, mem_count,
> +					      0, 0, true, VFIO_PCI_IO_WIDTH_8);
> +		if (done < 0)
> +			ret = done;
>  	}
>  
>  	return ret;

