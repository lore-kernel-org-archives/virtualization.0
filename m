Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.11.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798858343;
	b=vBCzEK/kdJqU0BklgwBMYF1/3SBB13k7ZDZYYiH+d90YxgX4kd30V0BD3v2P1Ib7XXBa
	 OmBtU3a4UQjzyM/SYHdfeiNhXSYN24lIKoVafZtU3JSUm+SQxrKZbRz7GOF+9cQyPqJrX
	 DhuwjLezR8dohD2C1/0SkSkpabm0rvlNjnbN0bIl9BzTMJ2+3bJ5RPEgu1j61scz5r0yH
	 Fo2438x4Jo6DBLqynEddXKJMI6lDBbMU8P+kEOtEygsgaWJAn3gPoWhtbEXCiKYlJsvJ0
	 lnxqUslmsNHz5W/2q+P3rPXU9GsIS0+spNaqJwIt+Mo1K1C+o4pbmMI623jcghLidag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798858343;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:In-Reply-To:References:
	 From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:
	 MIME-Version:Content-Type:Feedback-ID:X-SES-Outgoing;
	bh=OZ5e1sjk4Q8rmlUHWjbf0sWUm29N0dbIsRo4WOhcAiU=;
	b=WGyzE/7DDiv7fgi5WfgYQ5KeQ5ImiELPuuwDzZiylgdo9GRh9+aw8aRcti+zKFGyokyB
	 MeaZd/3P+lEkbiKJCcvFQzvOMVc3FOxd3ZOD4xG5dlyphLqh9UItU7XH5r10fM3hpzLdL
	 mV+MX7d904SR8sp4G+o/2hYFKl4QJnTO1ZYOJWSPWc3Yl571yl3x/zrxTWdeabxcCFlqi
	 2vv4r00+lDsTbptjpXmNrbzf3sFr5PITRrH4LViN+P1PIhtd1YSWEfLmhebMQOnb5SnZl
	 5TOYgFTiQSsvXY3FEzk5/gCAYhLBKdcm9b03T04q/eQrkB9GtWYwVm/47rD3996kfhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ahmedabdelfattah.dev;
	spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev;
	dkim=pass header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b="cV/lyrQ0";
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=FYwLjvXh;
	arc=none smtp.remote-ip=54.240.11.37
Received: from a11-37.smtp-out.amazonses.com (a11-37.smtp-out.amazonses.com [54.240.11.37])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48E51606A688
	for <virtualization@lists.linux.dev>; Sat,  2 Jan 2027 02:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48E51606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=send.ahmedabdelfattah.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ahmedabdelfattah.dev header.i=@ahmedabdelfattah.dev header.a=rsa-sha256 header.s=resend header.b=cV/lyrQ0;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=FYwLjvXh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple; s=resend;
	d=ahmedabdelfattah.dev; t=1798858342;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type;
	bh=9gTkDhvSmd8tIgB9ZVGEOJszFjmoUlVOftK0F+nNFfM=;
	b=cV/lyrQ0g/bMfgmpnUNH2XQYiySB5fXoIV+Mi+Tw71ltoAdfbSnGvcrNFmVdg/v1
	fntYWu/sGIG3WLiZOJ1Z6/v8NDwjWjZSZNdJEhnQ7x0qoIQV2ZSuse5tsLsY9f6GPkw
	bwnindhF/Uq0V8gPkg5itXREQA+WTkK5S3ip/8wc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1798858342;
	h=In-Reply-To:References:From:To:Cc:Subject:Message-ID:Content-Transfer-Encoding:Date:MIME-Version:Content-Type:Feedback-ID;
	bh=9gTkDhvSmd8tIgB9ZVGEOJszFjmoUlVOftK0F+nNFfM=;
	b=FYwLjvXhtXlcOgp4G8tJqmNKaWYoxYBc0TkyzWFWFm7TIjxE7o2+bBGVfRKqjvCw
	KQTBDoT/oxmuHKeNi6tmu8PIpbFD4zXF164gvDUF1KG5fORCdeQCx4Om1k2TsCuMyee
	QFBhgvkj76+joAmnusUBdhNVqG8npJ/Ms/+HeVJg=
In-Reply-To: <20261231214027.3330766-1-0xbeac@gmail.com>
References: <20261231203145.3228893-1-0xbeac@gmail.com>
 <20261231214027.3330766-1-0xbeac@gmail.com>
From: Ahmed Abdelfattah <me@ahmedabdelfattah.dev>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>, 
	Mike Christie <michael.christie@oracle.com>, 
	=?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	Paolo Bonzini <pbonzini@redhat.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, 
	virtualization@lists.linux.dev, kvm@vger.kernel.org, 
	netdev@vger.kernel.org
Subject: Re: [PATCH] vhost-scsi: sync RCU readers when freeing workers
Message-ID: <010001a2d44ffeff-e9f60ba3-f042-4ff8-a87c-1acec0797527-000000@email.amazonses.com>
Content-Transfer-Encoding: 7bit
Date: Sat, 2 Jan 2027 02:52:22 +0000
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Feedback-ID: :1.us-east-1.uCKvsN4fow5iTxhgdfCiLkD52dLS8e5zeZeNIHIyObThYgWj6io55JEpA9Lr59BibvMHOQwybONW0pi/CZ0koY1A1i17AG2yWEV8SeTaUDUkRN5zlcaoQEhviEafOoOqtPZhQs319GE3nsx7+JZeBdmAUyq6td6+kg0Qy2oXHvo=:1.us-east-1.pAEstvQcjyhQNKGKcgSlzI7SVR8ZSG5wSmKwiz/A8Dg=:AmazonSES
X-SES-Outgoing: 2027.01.02-54.240.11.37

On Fri, 1 Jan 2027 05:40:27 +0800, Yuansheng Yang wrote:
> vhost_scsi_release() already stops its virtqueues in vhost_dev_stop()
> before calling vhost_dev_cleanup(&vs->dev, false), so sync=false is
> intentional and this race is not reachable.

I think your patch was right, and the race can be reached. Work for the
vhost worker does not only come from the virtqueues. When a command
completes, the target core calls vhost_scsi_release_cmd() from its own
kworker, and that calls vhost_vq_work_queue().

vhost_scsi_clear_endpoint() waits for the running commands, but a
command is done as soon as the vhost worker has run the completion work.
If the worker is awake already, this can happen between llist_add() and
the wakeup in vhost_worker_queue(). Then the kworker still uses the
worker while vhost_dev_cleanup() frees it.

I can reproduce it in a VM with KASAN. To hit the window I added a delay
of 300 ms between llist_add() and the wakeup for kworkers, and closed
the device right after a READ had completed (on 4282ca8931bb):

  BUG: KASAN: slab-use-after-free in vhost_worker_queue+0x147/0x1a0
  Read of size 8 at addr ffff88800088d0b8 by task kworker/0:1/11
  Workqueue: target_completion target_complete_ok_work
  Call Trace:
   vhost_worker_queue+0x147/0x1a0
   vhost_vq_work_queue+0xdd/0xf0
   vhost_scsi_release_cmd+0xbf/0x140
   target_put_sess_cmd+0x752/0x7a0
   vhost_scsi_check_stop_free+0xd/0x10
   transport_cmd_check_stop_to_fabric.isra.0+0xd6/0xe0
   target_complete_ok_work+0x85d/0x8c0

With your patch the same test runs without a report.

It is the same problem that 803b45f83129 ("vhost: synchronize worker
freeing on vhost-net teardown") fixed for vhost-net. Would you like to
send the patch again? Sashiko is right about the Fixes tag, I think: it
should be 228a27cf78af, as 5efd97e6f0c7 only added the parameter.

Thanks,
Ahmed
