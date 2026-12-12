Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086028;
	b=1nV70hbBtrMdEIKd+AWI0BsLOXvwBWCXG9D12MkU6xZFjT0XoBd92C8xgAfEIQgpKDoO
	 G9Rtx7U7v3hc91RIyxgjOKqsgdr9S09q8t2zzHjFZWjYEuYDsKYz+y0dwPBzgyRyT2qy0
	 HPrwVbMcyHte5rZPofBrMIL04CI7TAjay3h4Pv5AqDXFQ0yGO0nm+45jRgQwmz2XaN6JN
	 D2HfSwKGrW1iDDdvAejX5/ygEGX2WTFPHjk60F540X3mThnN7tbFSg3LULFmcGFKQ4iJc
	 hdzbmkBmyDGY2qMAptUOOOAFzgLm6KHhDZhCNDsaAvZUrI2r+eY2g36aiMEDq6AoIXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086028;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=uuesmdTWOeuU16Ma946DWteCTJuwGK9SpiUachhq8eU=;
	b=qO2ISWKPi8Vm2+iamthbVYjP0ulIN6sfaYmwE43nJKVCM3ne2pyOX+ORmdZYRkOZwYqU
	 NQYjlAV94y5mRU40cH+S4MR0esEv7PvYRYd40Tz1NFYOMyvaY4GeWF8balvO0FHqCRt/0
	 zPGQwsEyi7p67E+wJDq2Px1np4z+5VZWrOcgmdJh97ipTujnow5+kfCANil3d6vOj/FJw
	 bbqmw3Vd4OsW535A6ftJb+0n4HXFpr2j6SaMpUBVZO48UmJ4UpwgFXJ5kjV0v+pP88Crb
	 EKZor77uckKwIKX9TupHgC7WrdtrhsblKLYks/NT2XDHDpLUloQgY9y9qfw+CytOwLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZbJDouY+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=igpTN7nH;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZbJDouY+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=igpTN7nH;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63EFF606A31D
	for <virtualization@lists.linux.dev>; Sat, 12 Dec 2026 14:33:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63EFF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZbJDouY+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=igpTN7nH;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZbJDouY+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=igpTN7nH
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 15D211F832;
	Sat, 12 Dec 2026 14:33:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797086025; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uuesmdTWOeuU16Ma946DWteCTJuwGK9SpiUachhq8eU=;
	b=ZbJDouY+iNbTukiQsq55NVvXr4t1MV0XJBVcKHTKYZG0yPULPEa4Z1ZhAHF8cgLN2M0WF+
	pvqqEzzwWKzflQuUaswZCc1os7UzChqWxRqeyWm/ZblmyYFwlzk8rGBchu4G1BdcINOCfJ
	n7k6Zrv8P57S83DwPNYBP5HrwU5csPw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797086025;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uuesmdTWOeuU16Ma946DWteCTJuwGK9SpiUachhq8eU=;
	b=igpTN7nHmnw4siRWV8rlHoWSPii6xAOtqzQCZRJH1EoBbs0VUX7P+a2h9sQV9pERNP9GhJ
	U0JBJzturWjpHZDA==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=ZbJDouY+;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=igpTN7nH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797086025; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uuesmdTWOeuU16Ma946DWteCTJuwGK9SpiUachhq8eU=;
	b=ZbJDouY+iNbTukiQsq55NVvXr4t1MV0XJBVcKHTKYZG0yPULPEa4Z1ZhAHF8cgLN2M0WF+
	pvqqEzzwWKzflQuUaswZCc1os7UzChqWxRqeyWm/ZblmyYFwlzk8rGBchu4G1BdcINOCfJ
	n7k6Zrv8P57S83DwPNYBP5HrwU5csPw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797086025;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uuesmdTWOeuU16Ma946DWteCTJuwGK9SpiUachhq8eU=;
	b=igpTN7nHmnw4siRWV8rlHoWSPii6xAOtqzQCZRJH1EoBbs0VUX7P+a2h9sQV9pERNP9GhJ
	U0JBJzturWjpHZDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 77850134C1;
	Sat, 12 Dec 2026 14:33:44 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id BxEPE0hbHWuvVQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Sat, 12 Dec 2026 14:33:44 +0000
Date: Sat, 12 Dec 2026 15:33:44 +0100
Message-ID: <875wwywotz.wl-tiwai@suse.de>
From: Takashi Iwai <tiwai@suse.de>
To: Lee Jones <lee@kernel.org>
Cc: linux-kernel@vger.kernel.org,	=?ISO-8859-1?Q?C=E1ssio?= Gabriel
 <cassiogabrielcontato@gmail.com>,	"Michael S. Tsirkin" <mst@redhat.com>,
	Anton Yakovlev <anton.yakovlev@opensynergy.com>,	Daniel Mack
 <zonque@gmail.com>,	Greg Kroah-Hartman <gregkh@suse.de>,	Jaroslav Kysela
 <perex@perex.cz>,	Karsten Wiese <fzu@wemgehoertderstaat.de>,
	linux-sound@vger.kernel.org,	Markus Grabner <line6@grabner-graz.at>,	Matias
 Ezequiel Vara Larsen <mvaralar@redhat.com>,	Matze Braun
 <MatzeBraun@gmx.de>,	Ricard Wanderlof <ricard.wanderlof@axis.com>,	Takashi
 Iwai <tiwai@suse.com>,	virtualization@lists.linux.dev,	William Light
 <wrl@illest.net>,	YuanZhe Liu <25031212351@stu.xidian.edu.cn>,	Zach Brown
 <zab@redhat.com>
Subject: Re: [PATCH 00/11] ALSA: Fix USB, VirtIO, and PCI audio issues (batch 2)
In-Reply-To: <20261211130835.3757133-1-lee@kernel.org>
References: <20261211130835.3757133-1-lee@kernel.org>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) Emacs/30.2 Mule/6.0
X-Mailing-List: virtualization@lists.linux.dev
List-Id: <virtualization.lists.linux.dev>
List-Post: <mailto:virtualization@lists.linux.dev>
List-Help: <mailto:virtualization+help@lists.linux.dev>
List-Subscribe: <mailto:virtualization+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:virtualization+unsubscribe@lists.linux.dev>
List-Owner: <mailto:virtualization+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
X-Spamd-Result: default: False [-12.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCPT_COUNT_TWELVE(0.00)[19];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmail.com,gmx.de];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,gmail.com,redhat.com,opensynergy.com,suse.de,perex.cz,wemgehoertderstaat.de,grabner-graz.at,gmx.de,axis.com,suse.com,lists.linux.dev,illest.net,stu.xidian.edu.cn];
	TO_MATCH_ENVRCPT_SOME(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 15D211F832
X-Spam-Flag: NO

On Fri, 11 Dec 2026 14:07:09 +0100,
Lee Jones wrote:
> 
> These issues were reported by Sashiko.
> 
> This second ALSA batch fixes eleven bounds-checking, URB teardown,
> message lifecycle, and buffer-management bugs across USB, VirtIO, and
> PCI audio drivers.
> 
> Cc: "Cássio Gabriel" <cassiogabrielcontato@gmail.com>
> Cc: "Michael S. Tsirkin" <mst@redhat.com>
> Cc: Anton Yakovlev <anton.yakovlev@opensynergy.com>
> Cc: Daniel Mack <zonque@gmail.com>
> Cc: Greg Kroah-Hartman <gregkh@suse.de>
> Cc: Jaroslav Kysela <perex@perex.cz>
> Cc: Karsten Wiese <fzu@wemgehoertderstaat.de>
> Cc: linux-sound@vger.kernel.org
> Cc: Markus Grabner <line6@grabner-graz.at>
> Cc: Matias Ezequiel Vara Larsen <mvaralar@redhat.com>
> Cc: Matze Braun <MatzeBraun@gmx.de>
> Cc: Ricard Wanderlof <ricard.wanderlof@axis.com>
> Cc: Takashi Iwai <tiwai@suse.com>
> Cc: virtualization@lists.linux.dev
> Cc: William Light <wrl@illest.net>
> Cc: YuanZhe Liu <25031212351@stu.xidian.edu.cn>
> Cc: Zach Brown <zab@redhat.com>
> 
> Lee Jones (11):
>   ALSA: line6: Drop oversized capture packets in handle_audio_in()
>   ALSA: line6: Reset only the prepared stream under its spinlock
>   ALSA: usx2y: Kill in04_urb before unlinking as04 sequence on
>     disconnect
>   ALSA: usb-us122l: Disallow writable mappings of read_size usb_stream
>     pages
>   ALSA: usb-us122l: Poison URBs during usb_stream_stop() to prevent
>     resubmission
>   ALSA: virtio: Constrain period_bytes to integer and bounds-check
>     message index
>   ALSA: virtio: Always refresh buffer_bytes and hw_ptr in
>     virtsnd_pcm_prepare()
>   ALSA: virtio: Synchronise message allocation and freeing with ack
>     callbacks
>   ALSA: usb-audio: Account for tx_length_quirk headers in playback URB
>     bounds
>   ALSA: caiaq: Publish cdev->input_dev only after
>     input_register_device() succeeds
>   ALSA: es1968: Guard against freeing mmapped buffers and clear runtime
>     buffer

I dropped patches #6, #8 and #11, while the rest have been applied to
for-next branch.


thanks,

Takashi
